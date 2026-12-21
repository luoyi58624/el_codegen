import 'package:test/test.dart';

import 'fixtures/models/comprehensive.dart';

void main() {
  group('同库多个 JSON 模型', () {
    test('AllFeaturesModel 通过模型自身工厂创建', () {
      final model = AllFeaturesModel.fromJson({
        'custom_key': 'hello',
        'withDefault': 100,
        'normalString': 'test',
        'normalInt': 1,
        'normalDouble': 2.0,
        'normalBool': true,
        'stringList': ['a'],
        'intSet': <int>{},
        'normalMap': <String, dynamic>{},
      });
      expect(model.withJsonKey, 'hello');
      expect(model.withDefault, 100);
    });
  });

  group('toJsonUnderline', () {
    test('AllFeaturesModel toJson 键名转为下划线', () {
      final model = AllFeaturesModel.defaultModel.copyWith(
        withJsonKey: 'v1',
        withDefault: 99,
        normalString: 'ns',
        normalInt: 10,
        normalDouble: 1.5,
        normalBool: false,
        stringList: ['x'],
        intSet: {1},
        normalMap: {'k': 'v'},
      );
      final json = model.toJson();
      expect(json['custom_key'], 'v1');
      expect(json['with_default'], 99);
      expect(json['normal_string'], 'ns');
      expect(json['normal_int'], 10);
      expect(json['normal_double'], 1.5);
      expect(json['normal_bool'], false);
      expect(json['string_list'], ['x']);
      // Set 不是 JSON 可编码类型，toJson 必须输出 List
      expect(json['int_set'], [1]);
      expect(json['normal_map'], {'k': 'v'});
    });
  });

  group('jsonKey', () {
    test('ElFieldGenerator(jsonKey:) 映射自定义键名', () {
      final json = {
        'custom_key': 'mapped_value',
        'withDefault': 7,
        'normalString': 'x',
        'normalInt': 1,
        'normalDouble': 1.0,
        'normalBool': true,
        'stringList': <String>[],
        'intSet': <int>[],
        'normalMap': <String, dynamic>{},
      };
      final model = AllFeaturesModel.fromJson(json);
      expect(model.withJsonKey, 'mapped_value');
    });

    test('nullableWithDefault 使用 nullable_key 映射', () {
      final model = AllFeaturesModel.fromJson({
        'custom_key': 'a',
        'nullable_key': 'from_json',
        'withDefault': 1,
        'normalString': 'b',
        'normalInt': 1,
        'normalDouble': 1.0,
        'normalBool': true,
        'stringList': <String>[],
        'intSet': <int>[],
        'normalMap': <String, dynamic>{},
      });
      expect(model.nullableWithDefault, 'from_json');
    });
  });

  group('defaultValue', () {
    test('ElFieldGenerator(defaultValue:) 注入到 defaultModel', () {
      final dm = AllFeaturesModel.defaultModel;
      expect(dm.withDefault, 42);
      expect(dm.nullableWithDefault, 'fallback');
    });

    test('字段缺失时使用 defaultValue 兜底', () {
      final model = AllFeaturesModel.fromJson({
        'custom_key': 'a',
        'normalString': 'b',
        'normalInt': 1,
        'normalDouble': 1.0,
        'normalBool': true,
        'stringList': <String>[],
        'intSet': <int>[],
        'normalMap': <String, dynamic>{},
      });
      // withDefault is missing from json, falls back to 42
      expect(model.withDefault, 42);
    });

    test('nullable 字段缺失时使用 defaultValue 兜底', () {
      final model = AllFeaturesModel.fromJson({
        'custom_key': 'a',
        'withDefault': 1,
        'normalString': 'b',
        'normalInt': 1,
        'normalDouble': 1.0,
        'normalBool': true,
        'stringList': <String>[],
        'intSet': <int>[],
        'normalMap': <String, dynamic>{},
      });
      expect(model.nullableWithDefault, 'fallback');
    });
  });

  group('@json 预设', () {
    test('JsonOnlyModel 生成 JSON 与相等性', () {
      final model = JsonOnlyModel.fromJson({'name': 'test', 'age': 20});
      expect(model.name, 'test');
      expect(model.age, 20);
      expect(model.toJson(), {'name': 'test', 'age': 20});
      expect(model, const JsonOnlyModel(name: 'test', age: 20));
    });
  });

  group('@copy 预设', () {
    test('CopyOnlyModel 生成复制、合并与相等性', () {
      final original = CopyOnlyModel(name: 'a', age: 1);
      final copy = original.copyWith(name: 'b');
      expect(copy.name, 'b');
      expect(copy.age, 1);

      final merged = original.merge(CopyOnlyModel(name: 'b', age: 2));
      expect(merged.name, 'b');
      expect(merged.age, 2);
      expect(original, const CopyOnlyModel(name: 'a', age: 1));
    });
  });

  group('merge 强制 copyWith', () {
    test('MergeForcesCopyWithModel merge=true 时强制生成 copyWith', () {
      final original = MergeForcesCopyWithModel(title: 'original');
      final copy = original.copyWith(title: 'copy');
      expect(copy.title, 'copy');

      final merged = original.merge(MergeForcesCopyWithModel(title: 'merged'));
      expect(merged.title, 'merged');
    });
  });

  group('generateEquality: false', () {
    test('关闭相等性仍生成 JSON、复制与合并', () {
      final model = NoPropsModel.fromJson({'value': 'hello'});
      expect(model.value, 'hello');
      expect(model.toJson(), {'value': 'hello'});

      final copy = model.copyWith(value: 'world');
      expect(copy.value, 'world');

      final merged = model.merge(NoPropsModel(value: 'merged'));
      expect(merged.value, 'merged');
    });
  });

  group('Custom 序列化', () {
    test('ElDateTimeSerialize 正确序列化/反序列化', () {
      final now = DateTime(2026, 5, 17, 12, 0, 0);
      final model = CustomSerializeModel(name: 'dt', dateField: now);
      final json = model.toJson();
      expect(json['dateField'], now.millisecondsSinceEpoch.toString());

      final restored = CustomSerializeModel.fromJson(json);
      expect(restored.dateField?.millisecondsSinceEpoch, now.millisecondsSinceEpoch);
    });

    test('ElDurationSerialize 正确序列化/反序列化', () {
      final duration = Duration(hours: 2, minutes: 30);
      final model = CustomSerializeModel(name: 'dur', durationField: duration);
      final json = model.toJson();
      expect(json['durationField'], duration.inMicroseconds.toString());

      final restored = CustomSerializeModel.fromJson(json);
      expect(restored.durationField?.inMicroseconds, duration.inMicroseconds);
    });

    test('Custom 序列化 null 值处理', () {
      final model = CustomSerializeModel(name: 'no_custom');
      final json = model.toJson();
      expect(json['dateField'], isNull);
      expect(json['durationField'], isNull);

      final restored = CustomSerializeModel.fromJson(json);
      expect(restored.dateField, isNull);
      expect(restored.durationField, isNull);
    });

    test('集合元素级自定义序列化：List<DateTime> 逐个编解码', () {
      final d1 = DateTime(2026, 1, 1);
      final d2 = DateTime(2026, 6, 15, 8, 30);
      final model = CustomSerializeModel(name: 'list', dateList: [d1, d2]);
      final json = model.toJson();
      expect(json['dateList'], [d1.millisecondsSinceEpoch.toString(), d2.millisecondsSinceEpoch.toString()]);

      final restored = CustomSerializeModel.fromJson(json);
      expect(restored.dateList, [d1, d2]);
    });

    test('集合元素级自定义序列化：元素为数字时间戳也能容错还原', () {
      final d1 = DateTime(2026, 3, 3);
      final restored = CustomSerializeModel.fromJson({
        'name': 'tolerant',
        // 后端把时间戳按数字下发是常态
        'date_list': [d1.millisecondsSinceEpoch],
      });
      expect(restored.dateList, [d1]);
    });

    test('非空自定义序列化字段使用构造函数默认值兜底', () {
      final restored = CustomSerializeModel.fromJson({'name': 'x'});
      expect(restored.timeout, const Duration(seconds: 3));

      final model = CustomSerializeModel(name: 'y', timeout: const Duration(minutes: 1));
      final json = model.toJson();
      final restored2 = CustomSerializeModel.fromJson(json);
      expect(restored2.timeout, const Duration(minutes: 1));
    });
  });

  group('useMerge', () {
    test('useMerge: true 强制使用 merge', () {
      final host = MergeHostModel(
        forceMergeField: MergeTargetModel(label: 't1', count: 10),
        autoDetectMergeField: MergeTargetModel(label: 't2', count: 20),
        noMergeField: MergeTargetModel(label: 't3', count: 30),
        name: 'host',
      );

      final copy = host.copyWith(forceMergeField: MergeTargetModel(label: 'new1', count: 0));
      // useMerge: true → field merged, label overwritten, count from new value
      expect(copy.forceMergeField!.label, 'new1');
      expect(copy.forceMergeField!.count, 0);
    });

    test('useMerge: true nullable 字段为 null 时不 crash', () {
      final host = MergeHostModel(name: 'host');
      final copy = host.copyWith(forceMergeField: MergeTargetModel(label: 'first', count: 1));
      expect(copy.forceMergeField!.label, 'first');
      expect(copy.forceMergeField!.count, 1);
    });

    test('copyWith 对对象字段直接替换', () {
      final host = MergeHostModel(
        forceMergeField: MergeTargetModel(label: 'f', count: 1),
        autoDetectMergeField: MergeTargetModel(label: 't2', count: 20),
        noMergeField: MergeTargetModel(label: 't3', count: 30),
        name: 'host',
      );

      final copy = host.copyWith(autoDetectMergeField: MergeTargetModel(label: 'detected', count: 0));
      // copyWith 直接使用传入的完整字段值。
      expect(copy.autoDetectMergeField!.label, 'detected');
      expect(copy.autoDetectMergeField!.count, 0);
    });

    test('useMerge: false 不应用 merge，直接替换', () {
      final host = MergeHostModel(
        forceMergeField: MergeTargetModel(label: 'f', count: 1),
        autoDetectMergeField: MergeTargetModel(label: 'a', count: 1),
        noMergeField: MergeTargetModel(label: 't3', count: 30),
        name: 'host',
      );

      final replacement = MergeTargetModel(label: 'replaced', count: 99);
      final copy = host.copyWith(noMergeField: replacement);
      // useMerge: false → field fully replaced
      expect(copy.noMergeField!.label, 'replaced');
      expect(copy.noMergeField!.count, 99);
    });
  });

  group('static merge', () {
    test('non-null 字段：merge 显式调用字段的静态合并方法', () {
      final host = StaticMergeHostModel(required$: StaticMergeBox(tag: 'a', weight: 1));
      final copy = host.merge(StaticMergeHostModel(required$: StaticMergeBox(tag: 'b', weight: 4)));
      // static merge: tag 取后者，weight 相加
      expect(copy.required$.tag, 'b');
      expect(copy.required$.weight, 5);
    });

    test('non-null 字段：copyWith 未传值时保留原值，不进静态合并', () {
      final host = StaticMergeHostModel(required$: StaticMergeBox(tag: 'a', weight: 1));
      final copy = host.copyWith();
      expect(copy.required$.tag, 'a');
      expect(copy.required$.weight, 1);
    });

    test('copyWith 对静态可合并对象也直接替换', () {
      final host1 = StaticMergeHostModel(required$: StaticMergeBox(tag: 'r', weight: 0));
      // this.optional == null → 取 incoming
      final copy1 = host1.copyWith(optional: StaticMergeBox(tag: 'x', weight: 7));
      expect(copy1.optional!.tag, 'x');
      expect(copy1.optional!.weight, 7);

      // incoming == null → 保留 this.optional
      final host2 = StaticMergeHostModel(
        optional: StaticMergeBox(tag: 'keep', weight: 9),
        required$: StaticMergeBox(tag: 'r', weight: 0),
      );
      final copy2 = host2.copyWith();
      expect(copy2.optional!.tag, 'keep');
      expect(copy2.optional!.weight, 9);

      // 两端非 null → 整字段替换
      final copy3 = host2.copyWith(optional: StaticMergeBox(tag: 'new', weight: 1));
      expect(copy3.optional!.tag, 'new');
      expect(copy3.optional!.weight, 1);
    });
  });

  group('相等性继承', () {
    test('父类字段和子类字段均参与相等性', () {
      const first = PropsChildModel(parentField: 'p', childField: 'c');
      const same = PropsChildModel(parentField: 'p', childField: 'c');
      expect(first, same);
      expect(first.hashCode, same.hashCode);
      expect(first, isNot(const PropsChildModel(parentField: 'other', childField: 'c')));
      expect(first, isNot(const PropsChildModel(parentField: 'p', childField: 'other')));
    });

    test('父子类比较保持对称', () {
      const parent = PropsParentModel(parentField: 'p');
      const child = PropsChildModel(parentField: 'p', childField: 'c');
      expect(parent == child, isFalse);
      expect(child == parent, isFalse);
    });
  });

  group('嵌套序列化模型', () {
    test('NestedModel 递归 fromJson/toJson', () {
      final json = {
        'label': 'parent',
        'child': {'label': 'child', 'child': null},
      };
      final model = NestedModel.fromJson(json);
      expect(model.label, 'parent');
      expect(model.child, isNotNull);
      expect(model.child!.label, 'child');
      expect(model.child!.child, isNull);
    });

    test('NestedModel toJson 嵌套输出', () {
      final model = NestedModel.defaultModel.copyWith(
        label: 'root',
        child: NestedModel.defaultModel.copyWith(label: 'leaf'),
      );
      final json = model.toJson();
      expect(json['label'], 'root');
      expect(json['child'], isA<Map<String, dynamic>>());
      expect((json['child'] as Map)['label'], 'leaf');
    });

    test('NestedModel toJson → fromJson 往返', () {
      final original = NestedModel.defaultModel.copyWith(
        label: 'root',
        child: NestedModel.defaultModel.copyWith(label: 'child'),
      );
      final json = original.toJson();
      final restored = NestedModel.fromJson(json);
      expect(restored.label, original.label);
      expect(restored.child?.label, original.child?.label);
    });

    test('NestedModel copyWith 替换嵌套模型', () {
      final original = NestedModel.defaultModel.copyWith(
        label: 'root',
        child: NestedModel.defaultModel.copyWith(label: 'old_child'),
      );
      final copy = original.copyWith(child: NestedModel.defaultModel.copyWith(label: 'new_child'));
      expect(copy.label, 'root');
      // copyWith 只替换字段；递归合并由 merge 提供。
      expect(copy.child?.label, 'new_child');
    });
  });

  group('defaultModel', () {
    test('AllFeaturesModel 有 const 构造器 → defaultModel 为 const', () {
      final dm = AllFeaturesModel.defaultModel;
      expect(dm.withJsonKey, '');
      expect(dm.withDefault, 42);
      expect(dm.nullableWithDefault, 'fallback');
      expect(dm.normalString, '');
      expect(dm.normalInt, 0);
      expect(dm.normalDouble, 0.0);
      expect(dm.normalBool, false);
      expect(dm.stringList, []);
      expect(dm.intSet, <int>{});
      expect(dm.normalMap, {});
    });

    test('NestedModel defaultModel 不包含嵌套 child', () {
      final dm = NestedModel.defaultModel;
      expect(dm.label, '');
      expect(dm.child, isNull);
    });

    test('CustomSerializeModel defaultModel 不含自定义序列化字段默认值', () {
      final dm = CustomSerializeModel.defaultModel;
      expect(dm.name, '');
      expect(dm.dateField, isNull);
      expect(dm.durationField, isNull);
    });
  });
}
