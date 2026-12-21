// GENERATED CODE - DO NOT MODIFY BY HAND

part of '../../models/comprehensive.dart';

// **************************************************************************
// _ModelGenerator
// **************************************************************************

mixin _$AllFeaturesModel implements ElMergeModel<AllFeaturesModel> {
  static const AllFeaturesModel defaultModel = AllFeaturesModel(
    withJsonKey: '',
    withDefault: 42,
    nullableWithDefault: "fallback",
    normalString: '',
    normalInt: 0,
    normalDouble: 0.0,
    normalBool: false,
    stringList: [],
    intSet: {},
    normalMap: {},
  );

  static AllFeaturesModel fromJson(Map<String, dynamic>? json) {
    if (json == null) return defaultModel;
    return AllFeaturesModel(
      withJsonKey:
          $ElGenUtil.readString(json, "custom_key", "custom_key") ?? '',
      withDefault:
          $ElGenUtil.readInt(json, "withDefault", "with_default") ?? 42,
      nullableWithDefault:
          $ElGenUtil.readString(json, "nullable_key", "nullable_key") ??
          "fallback",
      normalString:
          $ElGenUtil.readString(json, "normalString", "normal_string") ?? '',
      normalInt: $ElGenUtil.readInt(json, "normalInt", "normal_int") ?? 0,
      normalDouble:
          $ElGenUtil.readDouble(json, "normalDouble", "normal_double") ?? 0.0,
      normalBool:
          $ElGenUtil.readBool(json, "normalBool", "normal_bool") ?? false,
      stringList:
          $ElGenUtil.readList<String>(
            json,
            "stringList",
            null,
            "string_list",
          ) ??
          [],
      intSet: $ElGenUtil.readSet<int>(json, "intSet", null, "int_set") ?? {},
      normalMap:
          $ElGenUtil.readMap<dynamic>(json, "normalMap", null, "normal_map") ??
          {},
    );
  }

  Map<String, dynamic> _toJsonAllFeaturesModel() {
    final $self = this as AllFeaturesModel;
    return {
      "custom_key": $self.withJsonKey,
      "with_default": $self.withDefault,
      "nullable_key": $self.nullableWithDefault,
      "normal_string": $self.normalString,
      "normal_int": $self.normalInt,
      "normal_double": $self.normalDouble,
      "normal_bool": $self.normalBool,
      "string_list": $self.stringList,
      "int_set": $self.intSet.toList(),
      "normal_map": $self.normalMap,
    };
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! AllFeaturesModel || runtimeType != other.runtimeType) {
      return false;
    }
    final $self = this as AllFeaturesModel;
    return $self.withJsonKey == other.withJsonKey &&
        $self.withDefault == other.withDefault &&
        $self.nullableWithDefault == other.nullableWithDefault &&
        $self.normalString == other.normalString &&
        $self.normalInt == other.normalInt &&
        $self.normalDouble == other.normalDouble &&
        $self.normalBool == other.normalBool &&
        $ElGenUtil.valueEquals($self.stringList, other.stringList) &&
        $ElGenUtil.valueEquals($self.intSet, other.intSet) &&
        $ElGenUtil.valueEquals($self.normalMap, other.normalMap);
  }

  @override
  int get hashCode {
    final $self = this as AllFeaturesModel;
    return Object.hash(
      runtimeType,
      $self.withJsonKey.hashCode,
      $self.withDefault.hashCode,
      $self.nullableWithDefault.hashCode,
      $self.normalString.hashCode,
      $self.normalInt.hashCode,
      $self.normalDouble.hashCode,
      $self.normalBool.hashCode,
      $ElGenUtil.valueHash($self.stringList),
      $ElGenUtil.valueHash($self.intSet),
      $ElGenUtil.valueHash($self.normalMap),
    );
  }

  AllFeaturesModel copyWith({
    Object? withJsonKey = $absent,
    Object? withDefault = $absent,
    Object? nullableWithDefault = $absent,
    Object? normalString = $absent,
    Object? normalInt = $absent,
    Object? normalDouble = $absent,
    Object? normalBool = $absent,
    Object? stringList = $absent,
    Object? intSet = $absent,
    Object? normalMap = $absent,
  }) {
    final $self = this as AllFeaturesModel;
    return AllFeaturesModel(
      withJsonKey: identical(withJsonKey, $absent)
          ? $self.withJsonKey
          : withJsonKey! as String,
      withDefault: identical(withDefault, $absent)
          ? $self.withDefault
          : withDefault! as int,
      nullableWithDefault: identical(nullableWithDefault, $absent)
          ? $self.nullableWithDefault
          : nullableWithDefault as String?,
      normalString: identical(normalString, $absent)
          ? $self.normalString
          : normalString! as String,
      normalInt: identical(normalInt, $absent)
          ? $self.normalInt
          : normalInt! as int,
      normalDouble: identical(normalDouble, $absent)
          ? $self.normalDouble
          : (normalDouble! as num).toDouble(),
      normalBool: identical(normalBool, $absent)
          ? $self.normalBool
          : normalBool! as bool,
      stringList: identical(stringList, $absent)
          ? $self.stringList
          : stringList! as List<String>,
      intSet: identical(intSet, $absent) ? $self.intSet : intSet! as Set<int>,
      normalMap: identical(normalMap, $absent)
          ? $self.normalMap
          : normalMap! as Map<String, dynamic>,
    );
  }

  @override
  AllFeaturesModel merge(AllFeaturesModel? other) {
    final $self = this as AllFeaturesModel;
    if (other == null) return $self;

    return AllFeaturesModel(
      withJsonKey: other.withJsonKey,
      withDefault: other.withDefault,
      nullableWithDefault:
          other.nullableWithDefault ?? $self.nullableWithDefault,
      normalString: other.normalString,
      normalInt: other.normalInt,
      normalDouble: other.normalDouble,
      normalBool: other.normalBool,
      stringList: other.stringList,
      intSet: other.intSet,
      normalMap: other.normalMap,
    );
  }
}

mixin _$JsonOnlyModel {
  static const JsonOnlyModel defaultModel = JsonOnlyModel(name: '', age: 0);

  static JsonOnlyModel fromJson(Map<String, dynamic>? json) {
    if (json == null) return defaultModel;
    return JsonOnlyModel(
      name: $ElGenUtil.readString(json, "name", "name") ?? '',
      age: $ElGenUtil.readInt(json, "age", "age") ?? 0,
    );
  }

  Map<String, dynamic> _toJsonJsonOnlyModel() {
    final $self = this as JsonOnlyModel;
    return {"name": $self.name, "age": $self.age};
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! JsonOnlyModel || runtimeType != other.runtimeType) {
      return false;
    }
    final $self = this as JsonOnlyModel;
    return $self.name == other.name && $self.age == other.age;
  }

  @override
  int get hashCode {
    final $self = this as JsonOnlyModel;
    return Object.hash(runtimeType, $self.name.hashCode, $self.age.hashCode);
  }
}

mixin _$CopyOnlyModel implements ElMergeModel<CopyOnlyModel> {
  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! CopyOnlyModel || runtimeType != other.runtimeType) {
      return false;
    }
    final $self = this as CopyOnlyModel;
    return $self.name == other.name && $self.age == other.age;
  }

  @override
  int get hashCode {
    final $self = this as CopyOnlyModel;
    return Object.hash(runtimeType, $self.name.hashCode, $self.age.hashCode);
  }

  CopyOnlyModel copyWith({Object? name = $absent, Object? age = $absent}) {
    final $self = this as CopyOnlyModel;
    return CopyOnlyModel(
      name: identical(name, $absent) ? $self.name : name! as String,
      age: identical(age, $absent) ? $self.age : age! as int,
    );
  }

  @override
  CopyOnlyModel merge(CopyOnlyModel? other) {
    final $self = this as CopyOnlyModel;
    if (other == null) return $self;

    return CopyOnlyModel(name: other.name, age: other.age);
  }
}

mixin _$MergeForcesCopyWithModel
    implements ElMergeModel<MergeForcesCopyWithModel> {
  static const MergeForcesCopyWithModel defaultModel = MergeForcesCopyWithModel(
    title: '',
  );

  static MergeForcesCopyWithModel fromJson(Map<String, dynamic>? json) {
    if (json == null) return defaultModel;
    return MergeForcesCopyWithModel(
      title: $ElGenUtil.readString(json, "title", "title") ?? '',
    );
  }

  Map<String, dynamic> _toJsonMergeForcesCopyWithModel() {
    final $self = this as MergeForcesCopyWithModel;
    return {"title": $self.title};
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! MergeForcesCopyWithModel ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final $self = this as MergeForcesCopyWithModel;
    return $self.title == other.title;
  }

  @override
  int get hashCode {
    final $self = this as MergeForcesCopyWithModel;
    return Object.hash(runtimeType, $self.title.hashCode);
  }

  MergeForcesCopyWithModel copyWith({Object? title = $absent}) {
    final $self = this as MergeForcesCopyWithModel;
    return MergeForcesCopyWithModel(
      title: identical(title, $absent) ? $self.title : title! as String,
    );
  }

  @override
  MergeForcesCopyWithModel merge(MergeForcesCopyWithModel? other) {
    final $self = this as MergeForcesCopyWithModel;
    if (other == null) return $self;

    return MergeForcesCopyWithModel(title: other.title);
  }
}

mixin _$NoPropsModel implements ElMergeModel<NoPropsModel> {
  static const NoPropsModel defaultModel = NoPropsModel(value: '');

  static NoPropsModel fromJson(Map<String, dynamic>? json) {
    if (json == null) return defaultModel;
    return NoPropsModel(
      value: $ElGenUtil.readString(json, "value", "value") ?? '',
    );
  }

  Map<String, dynamic> _toJsonNoPropsModel() {
    final $self = this as NoPropsModel;
    return {"value": $self.value};
  }

  NoPropsModel copyWith({Object? value = $absent}) {
    final $self = this as NoPropsModel;
    return NoPropsModel(
      value: identical(value, $absent) ? $self.value : value! as String,
    );
  }

  @override
  NoPropsModel merge(NoPropsModel? other) {
    final $self = this as NoPropsModel;
    if (other == null) return $self;

    return NoPropsModel(value: other.value);
  }
}

mixin _$CustomSerializeModel implements ElMergeModel<CustomSerializeModel> {
  static const CustomSerializeModel defaultModel = CustomSerializeModel(
    name: '',
  );

  static CustomSerializeModel fromJson(Map<String, dynamic>? json) {
    if (json == null) return defaultModel;
    return CustomSerializeModel(
      dateField: $ElGenUtil.readWithSerializer<DateTime?>(
        json,
        "dateField",
        (const ElDateTimeSerialize()),
        "date_field",
      ),
      durationField: $ElGenUtil.readWithSerializer<Duration?>(
        json,
        "durationField",
        (const ElDurationSerialize()),
        "duration_field",
      ),
      dateList: $ElGenUtil.readListWithSerializer<DateTime>(
        json,
        "dateList",
        (const ElDateTimeSerialize()),
        "date_list",
      ),
      timeout:
          $ElGenUtil.readWithSerializer<Duration>(
            json,
            "timeout",
            (const ElDurationSerialize()),
            "timeout",
          ) ??
          const Duration(seconds: 3),
      name: $ElGenUtil.readString(json, "name", "name") ?? '',
    );
  }

  Map<String, dynamic> _toJsonCustomSerializeModel() {
    final $self = this as CustomSerializeModel;
    return {
      "dateField": (const ElDateTimeSerialize()).serialize($self.dateField),
      "durationField": (const ElDurationSerialize()).serialize(
        $self.durationField,
      ),
      "dateList": $self.dateList
          ?.map((e) => (const ElDateTimeSerialize()).serialize(e))
          .toList(),
      "timeout": (const ElDurationSerialize()).serialize($self.timeout),
      "name": $self.name,
    };
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! CustomSerializeModel || runtimeType != other.runtimeType) {
      return false;
    }
    final $self = this as CustomSerializeModel;
    return $self.dateField == other.dateField &&
        $self.durationField == other.durationField &&
        $ElGenUtil.valueEquals($self.dateList, other.dateList) &&
        $self.timeout == other.timeout &&
        $self.name == other.name;
  }

  @override
  int get hashCode {
    final $self = this as CustomSerializeModel;
    return Object.hash(
      runtimeType,
      $self.dateField.hashCode,
      $self.durationField.hashCode,
      $ElGenUtil.valueHash($self.dateList),
      $self.timeout.hashCode,
      $self.name.hashCode,
    );
  }

  CustomSerializeModel copyWith({
    Object? dateField = $absent,
    Object? durationField = $absent,
    Object? dateList = $absent,
    Object? timeout = $absent,
    Object? name = $absent,
  }) {
    final $self = this as CustomSerializeModel;
    return CustomSerializeModel(
      dateField: identical(dateField, $absent)
          ? $self.dateField
          : dateField as DateTime?,
      durationField: identical(durationField, $absent)
          ? $self.durationField
          : durationField as Duration?,
      dateList: identical(dateList, $absent)
          ? $self.dateList
          : dateList as List<DateTime>?,
      timeout: identical(timeout, $absent)
          ? $self.timeout
          : timeout! as Duration,
      name: identical(name, $absent) ? $self.name : name! as String,
    );
  }

  @override
  CustomSerializeModel merge(CustomSerializeModel? other) {
    final $self = this as CustomSerializeModel;
    if (other == null) return $self;

    return CustomSerializeModel(
      dateField: other.dateField ?? $self.dateField,
      durationField: other.durationField ?? $self.durationField,
      dateList: other.dateList ?? $self.dateList,
      timeout: other.timeout,
      name: other.name,
    );
  }
}

mixin _$MergeTargetModel implements ElMergeModel<MergeTargetModel> {
  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! MergeTargetModel || runtimeType != other.runtimeType) {
      return false;
    }
    final $self = this as MergeTargetModel;
    return $self.label == other.label && $self.count == other.count;
  }

  @override
  int get hashCode {
    final $self = this as MergeTargetModel;
    return Object.hash(runtimeType, $self.label.hashCode, $self.count.hashCode);
  }

  MergeTargetModel copyWith({
    Object? label = $absent,
    Object? count = $absent,
  }) {
    final $self = this as MergeTargetModel;
    return MergeTargetModel(
      label: identical(label, $absent) ? $self.label : label! as String,
      count: identical(count, $absent) ? $self.count : count! as int,
    );
  }

  @override
  MergeTargetModel merge(MergeTargetModel? other) {
    final $self = this as MergeTargetModel;
    if (other == null) return $self;

    return MergeTargetModel(label: other.label, count: other.count);
  }
}

mixin _$MergeHostModel implements ElMergeModel<MergeHostModel> {
  static const MergeHostModel defaultModel = MergeHostModel(
    forceMergeField: null,
    autoDetectMergeField: null,
    noMergeField: null,
    name: '',
  );

  static MergeHostModel fromJson(Map<String, dynamic>? json) {
    if (json == null) return defaultModel;
    return MergeHostModel(
      forceMergeField: json["forceMergeField"],
      autoDetectMergeField: json["autoDetectMergeField"],
      noMergeField: json["noMergeField"],
      name: $ElGenUtil.readString(json, "name", "name") ?? '',
    );
  }

  Map<String, dynamic> _toJsonMergeHostModel() {
    final $self = this as MergeHostModel;
    return {
      "forceMergeField": $self.forceMergeField,
      "autoDetectMergeField": $self.autoDetectMergeField,
      "noMergeField": $self.noMergeField,
      "name": $self.name,
    };
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! MergeHostModel || runtimeType != other.runtimeType) {
      return false;
    }
    final $self = this as MergeHostModel;
    return $self.forceMergeField == other.forceMergeField &&
        $self.autoDetectMergeField == other.autoDetectMergeField &&
        $self.noMergeField == other.noMergeField &&
        $self.name == other.name;
  }

  @override
  int get hashCode {
    final $self = this as MergeHostModel;
    return Object.hash(
      runtimeType,
      $self.forceMergeField.hashCode,
      $self.autoDetectMergeField.hashCode,
      $self.noMergeField.hashCode,
      $self.name.hashCode,
    );
  }

  MergeHostModel copyWith({
    Object? forceMergeField = $absent,
    Object? autoDetectMergeField = $absent,
    Object? noMergeField = $absent,
    Object? name = $absent,
  }) {
    final $self = this as MergeHostModel;
    return MergeHostModel(
      forceMergeField: identical(forceMergeField, $absent)
          ? $self.forceMergeField
          : forceMergeField as MergeTargetModel?,
      autoDetectMergeField: identical(autoDetectMergeField, $absent)
          ? $self.autoDetectMergeField
          : autoDetectMergeField as MergeTargetModel?,
      noMergeField: identical(noMergeField, $absent)
          ? $self.noMergeField
          : noMergeField as MergeTargetModel?,
      name: identical(name, $absent) ? $self.name : name! as String,
    );
  }

  @override
  MergeHostModel merge(MergeHostModel? other) {
    final $self = this as MergeHostModel;
    if (other == null) return $self;
    final $forceMergeField = other.forceMergeField;
    final $autoDetectMergeField = other.autoDetectMergeField;

    return MergeHostModel(
      forceMergeField: $self.forceMergeField == null
          ? $forceMergeField
          : ($forceMergeField == null
                ? $self.forceMergeField
                : $self.forceMergeField!.merge($forceMergeField)),
      autoDetectMergeField: $self.autoDetectMergeField == null
          ? $autoDetectMergeField
          : ($autoDetectMergeField == null
                ? $self.autoDetectMergeField
                : $self.autoDetectMergeField!.merge($autoDetectMergeField)),
      noMergeField: other.noMergeField ?? $self.noMergeField,
      name: other.name,
    );
  }
}

mixin _$StaticMergeHostModel implements ElMergeModel<StaticMergeHostModel> {
  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! StaticMergeHostModel || runtimeType != other.runtimeType) {
      return false;
    }
    final $self = this as StaticMergeHostModel;
    return $self.optional == other.optional &&
        $self.required$ == other.required$;
  }

  @override
  int get hashCode {
    final $self = this as StaticMergeHostModel;
    return Object.hash(
      runtimeType,
      $self.optional.hashCode,
      $self.required$.hashCode,
    );
  }

  StaticMergeHostModel copyWith({
    Object? optional = $absent,
    Object? required$ = $absent,
  }) {
    final $self = this as StaticMergeHostModel;
    return StaticMergeHostModel(
      optional: identical(optional, $absent)
          ? $self.optional
          : optional as StaticMergeBox?,
      required$: identical(required$, $absent)
          ? $self.required$
          : required$! as StaticMergeBox,
    );
  }

  @override
  StaticMergeHostModel merge(StaticMergeHostModel? other) {
    final $self = this as StaticMergeHostModel;
    if (other == null) return $self;
    final $optional = other.optional;
    final $required$ = other.required$;

    return StaticMergeHostModel(
      optional: $self.optional == null
          ? $optional
          : ($optional == null
                ? $self.optional
                : StaticMergeBox.merge($self.optional!, $optional)),
      required$: StaticMergeBox.merge($self.required$, $required$),
    );
  }
}

mixin _$PropsParentModel implements ElMergeModel<PropsParentModel> {
  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! PropsParentModel || runtimeType != other.runtimeType) {
      return false;
    }
    final $self = this as PropsParentModel;
    return $self.parentField == other.parentField;
  }

  @override
  int get hashCode {
    final $self = this as PropsParentModel;
    return Object.hash(runtimeType, $self.parentField.hashCode);
  }

  PropsParentModel copyWith({Object? parentField = $absent}) {
    final $self = this as PropsParentModel;
    return PropsParentModel(
      parentField: identical(parentField, $absent)
          ? $self.parentField
          : parentField! as String,
    );
  }

  @override
  PropsParentModel merge(PropsParentModel? other) {
    final $self = this as PropsParentModel;
    if (other == null) return $self;

    return PropsParentModel(parentField: other.parentField);
  }
}

mixin _$PropsChildModel on PropsParentModel {
  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! PropsChildModel || runtimeType != other.runtimeType) {
      return false;
    }
    final $self = this as PropsChildModel;
    return super == other && $self.childField == other.childField;
  }

  @override
  int get hashCode {
    final $self = this as PropsChildModel;
    return Object.hash(super.hashCode, $self.childField.hashCode);
  }

  @override
  PropsChildModel copyWith({
    Object? childField = $absent,
    Object? parentField = $absent,
  }) {
    final $self = this as PropsChildModel;
    return PropsChildModel(
      childField: identical(childField, $absent)
          ? $self.childField
          : childField! as String,
      parentField: identical(parentField, $absent)
          ? $self.parentField
          : parentField! as String,
    );
  }

  @override
  PropsChildModel merge(PropsParentModel? other) {
    final $self = this as PropsChildModel;
    if (other == null) return $self;
    final $PropsChildModel = other is PropsChildModel ? other : null;

    return PropsChildModel(
      childField: $PropsChildModel?.childField ?? $self.childField,
      parentField: other.parentField,
    );
  }
}

mixin _$NestedModel implements ElMergeModel<NestedModel> {
  static const NestedModel defaultModel = NestedModel(label: '');

  static NestedModel fromJson(Map<String, dynamic>? json) {
    if (json == null) return defaultModel;
    return NestedModel(
      label: $ElGenUtil.readString(json, "label", "label") ?? '',
      child: $ElGenUtil.readModel<NestedModel?>(
        json,
        "child",
        NestedModel.defaultModel,
        "child",
      ),
    );
  }

  Map<String, dynamic> _toJsonNestedModel() {
    final $self = this as NestedModel;
    return {"label": $self.label, "child": $self.child?.toJson()};
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! NestedModel || runtimeType != other.runtimeType) {
      return false;
    }
    final $self = this as NestedModel;
    return $self.label == other.label && $self.child == other.child;
  }

  @override
  int get hashCode {
    final $self = this as NestedModel;
    return Object.hash(runtimeType, $self.label.hashCode, $self.child.hashCode);
  }

  NestedModel copyWith({Object? label = $absent, Object? child = $absent}) {
    final $self = this as NestedModel;
    return NestedModel(
      label: identical(label, $absent) ? $self.label : label! as String,
      child: identical(child, $absent) ? $self.child : child as NestedModel?,
    );
  }

  @override
  NestedModel merge(NestedModel? other) {
    final $self = this as NestedModel;
    if (other == null) return $self;
    final $child = other.child;

    return NestedModel(
      label: other.label,
      child: $self.child == null
          ? $child
          : ($child == null ? $self.child : $self.child!.merge($child)),
    );
  }
}
