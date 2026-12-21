// GENERATED CODE - DO NOT MODIFY BY HAND

part of '../../models/user.dart';

// **************************************************************************
// _ModelGenerator
// **************************************************************************

mixin _$UserModel on ChildModel2 {
  static const UserModel defaultModel = UserModel();

  static UserModel fromJson(Map<String, dynamic>? json) {
    if (json == null) return defaultModel;
    return UserModel(
      username: $ElGenUtil.readString(json, "username", "username"),
      age: $ElGenUtil.readInt(json, "age", "age"),
      count: $ElGenUtil.readInt(json, "count", "count"),
      child: $ElGenUtil.readModel<UserModel?>(
        json,
        "child",
        UserModel.defaultModel,
        "child",
      ),
      children: $ElGenUtil.readList<UserModel>(
        json,
        "children",
        UserModel.defaultModel,
        "children",
      ),
      animalMap: $ElGenUtil.readMap<AnimalModel>(
        json,
        "animalMap",
        AnimalModel.defaultModel,
        "animal_map",
      ),
      mapField: $ElGenUtil.readMap<dynamic>(
        json,
        "mapField",
        null,
        "map_field",
      ),
      startDate: $ElGenUtil.readWithSerializer<DateTime?>(
        json,
        "startDate",
        (const ElDateTimeSerialize()),
        "start_date",
      ),
      endDate: $ElGenUtil.readWithSerializer<DateTime?>(
        json,
        "endDate",
        (const ElDateTimeSerialize()),
        "end_date",
      ),
      childName: $ElGenUtil.readString(json, "childName", "child_name"),
      parentName: $ElGenUtil.readString(json, "parentName", "parent_name"),
      rootName: $ElGenUtil.readString(json, "rootName", "root_name"),
    );
  }

  Map<String, dynamic> _toJsonUserModel() {
    final $self = this as UserModel;
    return {
      "username": $self.username,
      "age": $self.age,
      "count": $self.count,
      "child": $self.child?.toJson(),
      "children": $self.children?.map((e) => e.toJson()).toList(),
      "animalMap": $self.animalMap?.map(
        (key, value) => MapEntry(key, value.toJson()),
      ),
      "mapField": $self.mapField,
      "startDate": (const ElDateTimeSerialize()).serialize($self.startDate),
      "endDate": (const ElDateTimeSerialize()).serialize($self.endDate),
      "childName": $self.childName,
      "parentName": $self.parentName,
      "rootName": $self.rootName,
    };
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! UserModel || runtimeType != other.runtimeType) {
      return false;
    }
    final $self = this as UserModel;
    return super == other &&
        $self.username == other.username &&
        $self.age == other.age &&
        $self.count == other.count &&
        $self.child == other.child &&
        $ElGenUtil.valueEquals($self.children, other.children) &&
        $ElGenUtil.valueEquals($self.animalMap, other.animalMap) &&
        $ElGenUtil.valueEquals($self.mapField, other.mapField) &&
        $self.startDate == other.startDate &&
        $self.endDate == other.endDate &&
        $self.childName == other.childName;
  }

  @override
  int get hashCode {
    final $self = this as UserModel;
    return Object.hash(
      super.hashCode,
      $self.username.hashCode,
      $self.age.hashCode,
      $self.count.hashCode,
      $self.child.hashCode,
      $ElGenUtil.valueHash($self.children),
      $ElGenUtil.valueHash($self.animalMap),
      $ElGenUtil.valueHash($self.mapField),
      $self.startDate.hashCode,
      $self.endDate.hashCode,
      $self.childName.hashCode,
    );
  }

  @override
  UserModel copyWith({
    Object? username = $absent,
    Object? age = $absent,
    Object? count = $absent,
    Object? child = $absent,
    Object? children = $absent,
    Object? animalMap = $absent,
    Object? mapField = $absent,
    Object? startDate = $absent,
    Object? endDate = $absent,
    Object? childName = $absent,
    Object? parentName = $absent,
    Object? rootName = $absent,
  }) {
    final $self = this as UserModel;
    return UserModel(
      username: identical(username, $absent)
          ? $self.username
          : username as String?,
      age: identical(age, $absent) ? $self.age : age as int?,
      count: identical(count, $absent) ? $self.count : count as int?,
      child: identical(child, $absent) ? $self.child : child as UserModel?,
      children: identical(children, $absent)
          ? $self.children
          : children as List<UserModel>?,
      animalMap: identical(animalMap, $absent)
          ? $self.animalMap
          : animalMap as Map<String, AnimalModel>?,
      mapField: identical(mapField, $absent)
          ? $self.mapField
          : mapField as Map<dynamic, dynamic>?,
      startDate: identical(startDate, $absent)
          ? $self.startDate
          : startDate as DateTime?,
      endDate: identical(endDate, $absent)
          ? $self.endDate
          : endDate as DateTime?,
      childName: identical(childName, $absent)
          ? $self.childName
          : childName as String?,
      parentName: identical(parentName, $absent)
          ? $self.parentName
          : parentName as String?,
      rootName: identical(rootName, $absent)
          ? $self.rootName
          : rootName as String?,
    );
  }

  @override
  UserModel merge(RootModel? other) {
    final $self = this as UserModel;
    if (other == null) return $self;
    final $UserModel = other is UserModel ? other : null;
    final $child = $UserModel?.child;
    final $ChildModel2 = other is ChildModel2 ? other : null;
    final $ParentModel = other is ParentModel ? other : null;

    return UserModel(
      username: $UserModel?.username ?? $self.username,
      age: $UserModel?.age ?? $self.age,
      count: $UserModel?.count ?? $self.count,
      child: $self.child == null
          ? $child
          : ($child == null ? $self.child : $self.child!.merge($child)),
      children: $UserModel?.children ?? $self.children,
      animalMap: $UserModel?.animalMap ?? $self.animalMap,
      mapField: $UserModel?.mapField ?? $self.mapField,
      startDate: $UserModel?.startDate ?? $self.startDate,
      endDate: $UserModel?.endDate ?? $self.endDate,
      childName: $ChildModel2?.childName ?? $self.childName,
      parentName: $ParentModel?.parentName ?? $self.parentName,
      rootName: other.rootName ?? $self.rootName,
    );
  }
}
