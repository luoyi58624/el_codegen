import 'dart:io';

import 'package:build/build.dart';
import 'package:build_test/build_test.dart';
import 'package:el_gen/builder.dart';
import 'package:test/test.dart';

import 'fixtures/source_generator/source.dart';
import 'fixtures/support/builder_test_support.dart';

void main() {
  if (runGeneratorTestsInDartVm('test/source_generator_test.dart')) {
    return;
  }
  group('@ElSourceGenerator', () {
    test('主文件类声明与私有输出名保持源码一致', () {
      expect(
        generatedMainSource,
        _declarationSource('test/fixtures/source_generator/source.dart', 'class MainExample'),
      );
    });

    test('part 私有类与特殊字符保持源码一致', () {
      expect(
        generatedPartSource,
        _declarationSource('test/fixtures/source_generator/source_part.dart', 'class _PartExample'),
      );
      expect(generatedPartSource, contains(r'C:\docs\例子'));
      expect(generatedPartSource, contains(r"'$path\n$single"));
      expect(generatedPartSource, contains("\"\"\"contains '''\"\"\""));
      expect(generatedPartSource, contains("'''contains \"\"\"'''"));
    });

    test('拒绝非法输出名', () async {
      final logs = <String>[];
      final readerWriter = await createGeneratorReaderWriter();
      final result = await testBuilder(
        elSourceGeneratorBuilder(BuilderOptions.empty),
        {
          'generator_test|lib/invalid_name.dart': '''
import 'package:el_annotation/el_annotation.dart';
part 'invalid_name.g.dart';

@ElSourceGenerator('not-valid')
class Example {}
''',
        },
        rootPackage: 'generator_test',
        onLog: (record) => logs.add(record.toString()),
        readerWriter: readerWriter,
      );

      expect(result.succeeded, isFalse);
      expect(logs, contains(contains('不是合法的 Dart 标识符')));
    });

    test('拒绝覆盖同一库中手写的顶层声明', () async {
      final logs = <String>[];
      final result = await testBuilder(
        elSourceGeneratorBuilder(BuilderOptions.empty),
        {
          'generator_test|lib/conflict.dart': '''
import 'package:el_annotation/el_annotation.dart';
part 'conflict.g.dart';
part 'manual.dart';
@ElSourceGenerator('sampleCode')
class Example {}
''',
          'generator_test|lib/manual.dart': '''
part of 'conflict.dart';
const sampleCode = 'original';
''',
        },
        rootPackage: 'generator_test',
        onLog: (record) => logs.add(record.toString()),
        readerWriter: await createGeneratorReaderWriter(),
      );
      expect(result.succeeded, isFalse);
      expect(logs, contains(contains('已有顶层声明 `sampleCode`')));
    });

    test('拒绝同一 library 的重复输出名', () async {
      final logs = <String>[];
      final readerWriter = await createGeneratorReaderWriter();
      final result = await testBuilder(
        elSourceGeneratorBuilder(BuilderOptions.empty),
        {
          'generator_test|lib/duplicate_name.dart': '''
import 'package:el_annotation/el_annotation.dart';

part 'duplicate_name.g.dart';

@ElSourceGenerator('_code')
class FirstExample {}

@ElSourceGenerator('_code')
class SecondExample {}
''',
        },
        rootPackage: 'generator_test',
        onLog: (record) => logs.add(record.toString()),
        readerWriter: readerWriter,
      );

      expect(result.succeeded, isFalse);
      expect(logs, contains(contains('重复生成了 `_code`')));
    });
  });
}

String _declarationSource(String path, String marker) {
  final contents = File(path).readAsStringSync();
  return contents.substring(contents.indexOf(marker)).trimRight();
}
