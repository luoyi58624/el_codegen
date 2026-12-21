import 'package:analyzer/dart/analysis/utilities.dart';
import 'package:build/build.dart';
import 'package:build_test/build_test.dart';
import 'package:el_gen/builder.dart';
import 'package:test/test.dart';

import 'fixtures/support/builder_test_support.dart';

void main() {
  if (runGeneratorTestsInDartVm('test/model_generator_test.dart')) {
    return;
  }
  var caseIndex = 0;

  Future<({bool succeeded, String code, String logs})> generate(String declarations, {Builder? builder}) async {
    final readerWriter = await createGeneratorReaderWriter();
    final name = 'model_boundary_${caseIndex++}';
    final logs = <String>[];
    final result = await testBuilder(
      builder ?? elModelBuilder(BuilderOptions.empty),
      {
        'generator_test|lib/$name.dart':
            '''
import 'package:el_annotation/el_annotation.dart';
part '$name.g.dart';
$declarations
''',
      },
      rootPackage: 'generator_test',
      generateFor: {'generator_test|lib/$name.dart'},
      readerWriter: readerWriter,
      flattenOutput: true,
      onLog: (record) => logs.add(record.toString()),
    );
    // 读取本次构建的实际产物，避免依赖 build_runner 的缓存目录布局。
    final outputs = readerWriter.testing.assets
        .where((asset) => asset.package == 'generator_test' && asset.path.endsWith('.g.part'))
        .toList();
    if (result.succeeded) {
      expect(outputs, hasLength(1), reason: logs.join('\n'));
      expect(readerWriter.testing.readString(outputs.single), isNotEmpty);
    }
    return (
      succeeded: result.succeeded,
      code: outputs.isEmpty ? '' : readerWriter.testing.readString(outputs.single),
      logs: logs.join('\n'),
    );
  }

  group('模型生成边界', () {
    test('直接生成相等性与哈希，不再暴露 props', () async {
      final result = await generate(r'''
@ElModelGenerator(generateEquality: true)
class EqualityOnly with _$EqualityOnly {
  const EqualityOnly({this.name});
  final String? name;
}
''');
      expect(result.succeeded, isTrue, reason: result.logs);
      expect(result.code, contains('operator =='));
      expect(result.code, contains('get hashCode'));
      expect(result.code, contains('runtimeType'));
      expect(result.code, isNot(contains('get props')));
      expect(result.code, isNot(contains('_props')));
      expect(result.code, isNot(contains('copyWith')));
    });

    test('所有模型方法统一生成私有 mixin，不再生成公开扩展', () async {
      final result = await generate(r'''
@ElModelGenerator.all()
class UnifiedModel with _$UnifiedModel {
  const UnifiedModel({this.name});
  final String? name;
}
''');
      expect(result.succeeded, isTrue, reason: result.logs);
      expect(result.code, contains(r'mixin _$UnifiedModel'));
      expect(result.code, isNot(contains('extension UnifiedModel')));
      expect(result.code, contains('UnifiedModel copyWith'));
      expect(result.code, contains('UnifiedModel merge'));
      expect(result.code, contains('static UnifiedModel fromJson'));
    });

    test('实例样式生成私有 mixin，保留强类型和继承的合并参数', () async {
      final result = await generate(r'''
@ElModelGenerator.copy(generateEquality: false, useAbsent: false)
class BaseStyle with _$BaseStyle {
  const BaseStyle({this.label});
  final String? label;
}

@ElModelGenerator.copy(generateEquality: false, useAbsent: false)
class DerivedStyle extends BaseStyle with _$DerivedStyle {
  const DerivedStyle({super.label, this.onChange});
  final void Function(String, {int? count})? onChange;
}
''');
      expect(result.succeeded, isTrue, reason: result.logs);
      expect(parseString(content: result.code).errors, isEmpty);
      expect(result.code, contains(r'mixin _$BaseStyle'));
      expect(result.code, contains(r'mixin _$DerivedStyle on BaseStyle'));
      expect(result.code, contains('String? label'));
      expect(result.code, contains('DerivedStyle merge(BaseStyle? other)'));
      expect(result.code, isNot(contains(r'Object? label = $absent')));
    });

    test('私有命名形参使用真实存储字段生成复制、合并与相等性', () async {
      final result = await generate(r'''
@ElModelGenerator.copy()
class PrivateConfig {
  const PrivateConfig({this._interval});
  final int? _interval;
  int get interval => _interval ?? 100;
}
''');
      expect(result.succeeded, isTrue, reason: result.logs);
      expect(parseString(content: result.code).errors, isEmpty);
      expect(result.code, contains(r'Object? interval = $absent'));
      expect(result.code, contains(r'$self._interval'));
      expect(result.code, contains(r'other._interval ?? $self._interval'));
      expect(result.code, contains(r'$self._interval == other._interval'));
      expect(result.code, contains('get hashCode'));
      expect(result.code, isNot(contains('Object? _interval')));
      expect(result.code, isNot(contains('other.interval')));
    });

    test('私有命名形参的 JSON 键和重建参数使用公开名', () async {
      final result = await generate(r'''
@ElModelGenerator.all(generateEquality: false)
class PrivateJson {
  const PrivateJson({this._value});
  final int? _value;
  int get value => _value ?? 10;
}
''');
      expect(result.succeeded, isTrue, reason: result.logs);
      expect(parseString(content: result.code).errors, isEmpty);
      expect(result.code, contains('value:'));
      expect(result.code, contains(r'"value": $self._value'));
      expect(result.code, isNot(contains('"_value"')));
    });

    test('jsonKey 和默认值中的引号、换行、反斜杠与插值字符正确转义', () async {
      final result = await generate(r'''
@ElModelGenerator.all(generateEquality: false)
class EscapedModel {
  const EscapedModel({required this.value});
  @ElFieldGenerator(
    jsonKey: "user's\\key\$id\n下一行",
    defaultValue: "It's \\ready\n\$value",
  )
  final String value;
}
''');
      expect(result.succeeded, isTrue, reason: result.logs);
      expect(parseString(content: result.code).errors, isEmpty);
    });

    test('保留枚举序列化器的构造参数', () async {
      final result = await generate('''
enum Status { ready, done }
@ElModelGenerator.all(generateEquality: false)
class EnumModel {
  const EnumModel({this.status});
  @ElEnumSerialize(Status.values)
  final Status? status;
}
''');
      expect(result.succeeded, isTrue, reason: result.logs);
      expect(result.code, contains('ElEnumSerialize(Status.values)'));
      expect(result.code, isNot(contains('ElEnumSerialize()')));
    });

    test('保留命名构造及其命名参数', () async {
      final result = await generate('''
class ScaledDuration implements ElSerialize<Duration> {
  const ScaledDuration.seconds({required this.factor});
  final int factor;
  @override
  String? serialize(Duration? value) => null;
  @override
  Duration? deserialize(String? value) => null;
}
@ElModelGenerator.all(generateEquality: false)
class DurationModel {
  const DurationModel({this.value});
  @ScaledDuration.seconds(factor: 3)
  final Duration? value;
}
''');
      expect(result.succeeded, isTrue, reason: result.logs);
      expect(result.code, contains('ScaledDuration.seconds(factor: 3)'));
    });

    test('嵌套泛型按类型参数生成，不能把内层逗号当作外层分隔', () async {
      final result = await generate('''
@ElModelGenerator.all(generateEquality: false)
class NestedCollections {
  const NestedCollections({required this.matrix, required this.rows});
  final Map<String, Map<String, int>> matrix;
  final List<Map<String, List<int?>>> rows;
}
''');
      expect(result.succeeded, isTrue, reason: result.logs);
      expect(parseString(content: result.code).errors, isEmpty);
      expect(result.code, isNot(contains('<null>')));
    });

    test('无名构造不受其他构造函数的声明顺序影响', () async {
      final result = await generate('''
@ElModelGenerator.json(generateEquality: false)
class ConstructorOrder {
  const ConstructorOrder.other({this.ignored = 0}) : name = '';
  const ConstructorOrder({required this.name}) : ignored = 0;
  final String name;
  final int ignored;
}
''');
      expect(result.succeeded, isTrue, reason: result.logs);
      expect(result.code, contains('name:'));
      expect(result.code, isNot(contains('ignored:')));
    });

    for (final entry in {
      'typedMap': r'''
@ElModelGenerator(generateEquality: true)
class NullableValues with _$NullableValues {
  const NullableValues({this.tokens});
  @ElFieldGenerator(equality: ElFieldEquality.typedMap)
  final Map<Object, Object?>? tokens;
}
''',
      '手写相等性': r'''
@ElModelGenerator(generateEquality: true)
class ManualEquality with _$ManualEquality {
  const ManualEquality();
  @override
  bool operator ==(Object other) => identical(this, other);
  @override
  int get hashCode => 0;
}
''',
      '父类复制参数': r'''
@ElModelGenerator.copy(generateEquality: false)
class CopyParent with _$CopyParent {
  const CopyParent({this.name});
  final String? name;
}
@ElModelGenerator.copy(generateEquality: false)
class CopyChild extends CopyParent with _$CopyChild {
  const CopyChild({this.depth});
  final int? depth;
}
''',
      '缺少无名构造': '''
@ElModelGenerator.copy(generateEquality: false)
class NamedOnly {
  const NamedOnly.named({this.value});
  final String? value;
}
''',
      '位置参数': '''
@ElModelGenerator.copy(generateEquality: false)
class Positional {
  const Positional(this.value);
  final String value;
}
''',
      '泛型模型': '''
@ElModelGenerator.copy(generateEquality: false)
class GenericModel<T> {
  const GenericModel({required this.value});
  final T value;
}
''',
      '抽象类': '''
@ElModelGenerator.copy(generateEquality: false)
abstract class AbstractModel {
  const AbstractModel({this.value});
  final String? value;
}
''',
      'Map 的键': '''
@ElModelGenerator.json(generateEquality: false)
class NumericKeys {
  const NumericKeys({required this.values});
  final Map<int, String> values;
}
''',
    }.entries) {
      test('生成阶段明确报告${entry.key}', () async {
        final result = await generate(entry.value);
        expect(result.succeeded, isFalse);
        expect(result.logs, contains(entry.key));
      });
    }

    test('接口名字包含 ElSerializeModel 不代表实现了框架接口', () async {
      final result = await generate('''
abstract interface class FakeElSerializeModel {}
class Payload implements FakeElSerializeModel {}
@ElModelGenerator.json(generateEquality: false)
class UnrelatedModel {
  const UnrelatedModel({this.payload});
  final Payload? payload;
}
''');
      expect(result.succeeded, isTrue, reason: result.logs);
      expect(result.code, isNot(contains('PayloadExt.defaultModel')));
      expect(result.code, isNot(contains('payload?.toJson()')));
    });

    test('不同构建器统一生成私有 mixin', () async {
      final first = elModelBuilder(BuilderOptions.empty);
      elModelBuilder(BuilderOptions.empty);
      final result = await generate('''
@ElModelGenerator.copy(generateEquality: false)
class ConfigModel {
  const ConfigModel({this.value});
  final String? value;
}
''', builder: first);
      expect(result.succeeded, isTrue, reason: result.logs);
      expect(result.code, contains(r'mixin _$ConfigModel'));
      expect(result.code, isNot(contains('extension ')));
    });

    test('已移除的扩展后缀配置明确报错', () {
      for (final suffix in ['Ext', '', 'not-valid', 123]) {
        expect(
          () => elModelBuilder(BuilderOptions({'ext_suffix': suffix})),
          throwsA(isA<ArgumentError>().having((error) => error.toString(), 'message', contains('ext_suffix'))),
        );
      }
    });
  });
}
