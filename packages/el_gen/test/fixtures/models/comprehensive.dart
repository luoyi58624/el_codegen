import 'package:el_annotation/el_annotation.dart';

part '../generates/models/comprehensive.g.dart';

// ========================================================================
// 1. @all 全部功能 + toJsonUnderline + 所有字段注解
// ========================================================================

@ElModelGenerator.all(toJsonUnderline: true)
class AllFeaturesModel with _$AllFeaturesModel implements ElSerializeModel<AllFeaturesModel> {
  /// 生成器提供的默认模型。
  static final AllFeaturesModel defaultModel = _$AllFeaturesModel.defaultModel;

  /// 从 JSON 创建模型。
  factory AllFeaturesModel.fromJson(Map<String, dynamic>? json) => _$AllFeaturesModel.fromJson(json);

  @ElFieldGenerator(jsonKey: 'custom_key')
  final String withJsonKey;

  @ElFieldGenerator(defaultValue: 42)
  final int withDefault;

  @ElFieldGenerator(jsonKey: 'nullable_key', defaultValue: 'fallback')
  final String? nullableWithDefault;

  final String normalString;
  final int normalInt;
  final double normalDouble;
  final bool normalBool;
  final List<String> stringList;
  final Set<int> intSet;
  final Map<String, dynamic> normalMap;

  const AllFeaturesModel({
    required this.withJsonKey,
    required this.withDefault,
    this.nullableWithDefault,
    required this.normalString,
    required this.normalInt,
    required this.normalDouble,
    required this.normalBool,
    required this.stringList,
    required this.intSet,
    required this.normalMap,
  });

  @override
  AllFeaturesModel fromJson(Map<String, dynamic>? json) => _$AllFeaturesModel.fromJson(json);

  @override
  Map<String, dynamic> toJson() => _toJsonAllFeaturesModel();
}

// ========================================================================
// 2. @json 预设 — 仅生成 fromJson + toJson + props，无 copyWith/merge
// ========================================================================

@ElModelGenerator.json()
class JsonOnlyModel with _$JsonOnlyModel implements ElSerializeModel<JsonOnlyModel> {
  /// 生成器提供的默认模型。
  static final JsonOnlyModel defaultModel = _$JsonOnlyModel.defaultModel;

  /// 从 JSON 创建模型。
  factory JsonOnlyModel.fromJson(Map<String, dynamic>? json) => _$JsonOnlyModel.fromJson(json);

  final String name;
  final int age;

  const JsonOnlyModel({required this.name, required this.age});

  @override
  JsonOnlyModel fromJson(Map<String, dynamic>? json) => _$JsonOnlyModel.fromJson(json);

  @override
  Map<String, dynamic> toJson() => _toJsonJsonOnlyModel();
}

// ========================================================================
// 3. @copy 预设 — 仅生成 copyWith + merge + props，无 fromJson/toJson
// ========================================================================

@ElModelGenerator.copy()
class CopyOnlyModel with _$CopyOnlyModel {
  final String name;
  final int age;

  const CopyOnlyModel({required this.name, required this.age});
}

// ========================================================================
// 4. 自定义组合 — fromJson + toJson + merge (merge 强制 copyWith=true)
// ========================================================================

@ElModelGenerator(formJson: true, toJson: true, merge: true, generateEquality: true)
class MergeForcesCopyWithModel with _$MergeForcesCopyWithModel implements ElSerializeModel<MergeForcesCopyWithModel> {
  /// 生成器提供的默认模型。
  static final MergeForcesCopyWithModel defaultModel = _$MergeForcesCopyWithModel.defaultModel;

  /// 从 JSON 创建模型。
  factory MergeForcesCopyWithModel.fromJson(Map<String, dynamic>? json) => _$MergeForcesCopyWithModel.fromJson(json);

  final String title;

  const MergeForcesCopyWithModel({required this.title});

  @override
  MergeForcesCopyWithModel fromJson(Map<String, dynamic>? json) => _$MergeForcesCopyWithModel.fromJson(json);

  @override
  Map<String, dynamic> toJson() => _toJsonMergeForcesCopyWithModel();
}

// ========================================================================
// 5. generateEquality: false — 不生成 _props
// ========================================================================

@ElModelGenerator.all(generateEquality: false)
class NoPropsModel with _$NoPropsModel implements ElSerializeModel<NoPropsModel> {
  /// 生成器提供的默认模型。
  static final NoPropsModel defaultModel = _$NoPropsModel.defaultModel;

  /// 从 JSON 创建模型。
  factory NoPropsModel.fromJson(Map<String, dynamic>? json) => _$NoPropsModel.fromJson(json);

  final String value;

  const NoPropsModel({required this.value});

  @override
  NoPropsModel fromJson(Map<String, dynamic>? json) => _$NoPropsModel.fromJson(json);

  @override
  Map<String, dynamic> toJson() => _toJsonNoPropsModel();
}

// ========================================================================
// 6. Custom 序列化类型 (ElDateTimeSerialize / ElDurationSerialize)
// ========================================================================

@ElModelGenerator.all()
class CustomSerializeModel with _$CustomSerializeModel implements ElSerializeModel<CustomSerializeModel> {
  /// 生成器提供的默认模型。
  static final CustomSerializeModel defaultModel = _$CustomSerializeModel.defaultModel;

  /// 从 JSON 创建模型。
  factory CustomSerializeModel.fromJson(Map<String, dynamic>? json) => _$CustomSerializeModel.fromJson(json);

  @ElDateTimeSerialize()
  final DateTime? dateField;

  @ElDurationSerialize()
  final Duration? durationField;

  /// 集合元素级自定义序列化
  @ElDateTimeSerialize()
  final List<DateTime>? dateList;

  /// 非空自定义序列化字段：构造函数默认值会被生成器用作 fromJson 兜底
  @ElDurationSerialize()
  final Duration timeout;

  final String name;

  const CustomSerializeModel({
    this.dateField,
    this.durationField,
    this.dateList,
    this.timeout = const Duration(seconds: 3),
    required this.name,
  });

  @override
  CustomSerializeModel fromJson(Map<String, dynamic>? json) => _$CustomSerializeModel.fromJson(json);

  @override
  Map<String, dynamic> toJson() => _toJsonCustomSerializeModel();
}

// ========================================================================
// 7. useMerge 控制 — 测试 ElFieldGenerator.useMerge
// ========================================================================

@ElModelGenerator.copy()
class MergeTargetModel with _$MergeTargetModel {
  final String label;
  final int count;

  const MergeTargetModel({required this.label, required this.count});
}

@ElModelGenerator.all()
class MergeHostModel with _$MergeHostModel implements ElSerializeModel<MergeHostModel> {
  /// 生成器提供的默认模型。
  static final MergeHostModel defaultModel = _$MergeHostModel.defaultModel;

  /// 从 JSON 创建模型。
  factory MergeHostModel.fromJson(Map<String, dynamic>? json) => _$MergeHostModel.fromJson(json);

  @ElFieldGenerator(useMerge: true)
  final MergeTargetModel? forceMergeField;

  /// 显式声明递归合并，copyWith 仍然整字段替换。
  @ElFieldGenerator(useMerge: true)
  final MergeTargetModel? autoDetectMergeField;

  @ElFieldGenerator(useMerge: false)
  final MergeTargetModel? noMergeField;

  final String name;

  const MergeHostModel({this.forceMergeField, this.autoDetectMergeField, this.noMergeField, required this.name});

  @override
  MergeHostModel fromJson(Map<String, dynamic>? json) => _$MergeHostModel.fromJson(json);

  @override
  Map<String, dynamic> toJson() => _toJsonMergeHostModel();
}

// ========================================================================
// 7b. static merge 范式 — 仿 Flutter Border.merge(a, b) 静态合并
// ========================================================================

/// 仿 [Border.merge] 静态合并范式：`static T merge(T, T)`。
/// generator 应识别为 [static] 并生成 `T.merge(a, b)` 调用。
class StaticMergeBox {
  const StaticMergeBox({required this.tag, required this.weight});

  final String tag;
  final int weight;

  /// 静态合并：tag 取后者，weight 相加。
  static StaticMergeBox merge(StaticMergeBox a, StaticMergeBox b) {
    return StaticMergeBox(tag: b.tag, weight: a.weight + b.weight);
  }
}

@ElModelGenerator.copy()
class StaticMergeHostModel with _$StaticMergeHostModel {
  /// 可空：merge 时双向 null 守卫并调用静态合并。
  @ElFieldGenerator(useMerge: true)
  final StaticMergeBox? optional;

  /// 非空：merge 时直接调用 `T.merge(a, b)`。
  @ElFieldGenerator(useMerge: true)
  final StaticMergeBox required$;

  const StaticMergeHostModel({this.optional, required this.required$});
}

// ========================================================================
// 8. 继承链 — 验证子类 _props 不包含父类字段
// ========================================================================

@ElModelGenerator.copy(generateEquality: true)
class PropsParentModel with _$PropsParentModel {
  final String parentField;

  const PropsParentModel({required this.parentField});
}

@ElModelGenerator.copy(generateEquality: true)
class PropsChildModel extends PropsParentModel with _$PropsChildModel {
  final String childField;

  const PropsChildModel({required this.childField, required super.parentField});
}

// ========================================================================
// 9. 嵌套序列化模型 fromJson / toJson
// ========================================================================

@ElModelGenerator.all()
class NestedModel with _$NestedModel implements ElSerializeModel<NestedModel> {
  /// 生成器提供的默认模型。
  static final NestedModel defaultModel = _$NestedModel.defaultModel;

  /// 从 JSON 创建模型。
  factory NestedModel.fromJson(Map<String, dynamic>? json) => _$NestedModel.fromJson(json);

  final String label;
  @ElFieldGenerator(useMerge: true)
  final NestedModel? child;

  const NestedModel({required this.label, this.child});

  @override
  NestedModel fromJson(Map<String, dynamic>? json) => _$NestedModel.fromJson(json);

  @override
  Map<String, dynamic> toJson() => _toJsonNestedModel();
}
