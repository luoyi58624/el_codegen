import 'dart:io';
import 'dart:isolate';

import 'package:analyzer/dart/analysis/utilities.dart';
import 'package:build/build.dart';
import 'package:build_test/build_test.dart';
import 'package:el_gen/builder.dart';
import 'package:test/test.dart';

import 'fixtures/support/builder_test_support.dart';

void main() {
  if (runGeneratorTestsInDartVm('test/theme_generator_test.dart')) return;

  Future<({bool succeeded, String code, String logs})> generate(String declaration) async {
    // 只加载注解实际依赖的源码，避免每个用例扫描整个 Flutter 工作区。
    final readerWriter = TestReaderWriter(rootPackage: 'generator_test', flattenOutput: true);
    for (final path in ['src/model.dart', 'src/theme.dart']) {
      readerWriter.testing.writeString(
        AssetId('el_annotation', 'lib/$path'),
        File('../el_annotation/lib/$path').readAsStringSync(),
      );
    }
    readerWriter.testing.writeString(
      AssetId('el_annotation', 'lib/el_annotation.dart'),
      "export 'src/model.dart'; export 'src/theme.dart';",
    );
    final metaUri = await Isolate.resolvePackageUri(Uri.parse('package:meta/meta_meta.dart'));
    readerWriter.testing.writeString(AssetId('meta', 'lib/meta_meta.dart'), File.fromUri(metaUri!).readAsStringSync());
    final logs = <String>[];
    final result = await testBuilder(
      elThemeBuilder(BuilderOptions.empty),
      {
        'generator_test|lib/theme.dart':
            '''
import 'package:el_annotation/el_annotation.dart';
part 'theme.g.dart';
$declaration
''',
      },
      rootPackage: 'generator_test',
      generateFor: {'generator_test|lib/theme.dart'},
      readerWriter: readerWriter,
      onLog: (record) => logs.add(record.toString()),
    );
    final outputs = readerWriter.testing.assets.where(
      (asset) => asset.package == 'generator_test' && asset.path.endsWith('.g.part'),
    );
    return (
      succeeded: result.succeeded,
      code: outputs.isEmpty ? '' : readerWriter.testing.readString(outputs.single),
      logs: logs.join('\n'),
    );
  }

  test('复用模型 merge 和显式 defaultTheme，不要求 El 前缀或无参构造', () async {
    final result = await generate(r'''
@ElModelGenerator.copy()
@ElThemeGenerator()
class MenuThemeData with _$MenuThemeData {
  const MenuThemeData({required this.size});
  static const defaultTheme = MenuThemeData(size: 40);
  final double size;
}
''');
    expect(result.succeeded, isTrue, reason: result.logs);
    expect(parseString(content: result.code, throwIfDiagnostics: false).errors, isEmpty);
    expect(result.code, contains('class MenuTheme extends StatelessWidget'));
    expect(result.code, contains('class _\$MenuTheme extends InheritedTheme'));
    expect(result.code, contains('static MenuThemeData of('));
    expect(result.code, contains('maybeOf(context) ?? MenuThemeData.defaultTheme'));
    expect(result.code, contains('of(context).merge(data)'));
    expect(result.code, contains('Widget wrap('));
    expect(result.code, isNot(contains('isDark')));
  });

  test('支持手写 merge，不依赖模型生成器的执行顺序', () async {
    final result = await generate('''
@ElThemeGenerator()
class PanelThemeData {
  const PanelThemeData();
  static const defaultTheme = PanelThemeData();
  PanelThemeData merge(PanelThemeData? other) => other ?? this;
}
''');
    expect(result.succeeded, isTrue, reason: result.logs);
    expect(result.code, contains('class PanelTheme extends StatelessWidget'));
  });

  for (final entry in <String, String>{
    '@ElThemeGenerator() class WrongName { const WrongName(); }': '必须以 ThemeData 结尾',
    '@ElThemeGenerator() abstract class MenuThemeData { const MenuThemeData(); }': '非抽象、非泛型',
    '@ElThemeGenerator() class MenuThemeData<T> { const MenuThemeData(); }': '非抽象、非泛型',
    '@ElThemeGenerator() class MenuThemeData { const MenuThemeData(); }': '须提供 merge 方法',
  }.entries) {
    test('生成阶段拒绝：${entry.key}', () async {
      final result = await generate(entry.key);
      expect(result.succeeded, isFalse);
      expect(result.logs, contains(entry.value));
    });
  }

  for (final declaration in [
    '',
    'static final defaultTheme = MenuThemeData();',
    'final defaultTheme = 1;',
    'static const defaultTheme = 1;',
    'static const MenuThemeData? defaultTheme = null;',
  ]) {
    test('生成阶段拒绝缺失或无效的 defaultTheme：$declaration', () async {
      final result = await generate('''
@ElThemeGenerator()
class MenuThemeData {
  const MenuThemeData();
  $declaration
  MenuThemeData merge(MenuThemeData? other) => other ?? this;
}
''');
      expect(result.succeeded, isFalse);
      expect(result.logs, contains('须声明本类型的 static const defaultTheme'));
    });
  }
}
