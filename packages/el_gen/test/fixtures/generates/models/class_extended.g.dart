// GENERATED CODE - DO NOT MODIFY BY HAND

part of '../../models/class_extended.dart';

// **************************************************************************
// _ModelGenerator
// **************************************************************************

mixin _$RootModel implements ElMergeModel<RootModel> {
  RootModel copyWith({Object? rootName = $absent}) {
    final $self = this as RootModel;
    return RootModel(
      rootName: identical(rootName, $absent)
          ? $self.rootName
          : rootName as String?,
    );
  }

  @override
  RootModel merge(RootModel? other) {
    final $self = this as RootModel;
    if (other == null) return $self;

    return RootModel(rootName: other.rootName ?? $self.rootName);
  }
}

mixin _$ParentModel on RootModel {
  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! ParentModel || runtimeType != other.runtimeType) {
      return false;
    }
    final $self = this as ParentModel;
    return $self.parentName == other.parentName &&
        $self.rootName == other.rootName;
  }

  @override
  int get hashCode {
    final $self = this as ParentModel;
    return Object.hash(
      runtimeType,
      $self.parentName.hashCode,
      $self.rootName.hashCode,
    );
  }

  @override
  ParentModel copyWith({
    Object? parentName = $absent,
    Object? rootName = $absent,
  }) {
    final $self = this as ParentModel;
    return ParentModel(
      parentName: identical(parentName, $absent)
          ? $self.parentName
          : parentName as String?,
      rootName: identical(rootName, $absent)
          ? $self.rootName
          : rootName as String?,
    );
  }

  @override
  ParentModel merge(RootModel? other) {
    final $self = this as ParentModel;
    if (other == null) return $self;
    final $ParentModel = other is ParentModel ? other : null;

    return ParentModel(
      parentName: $ParentModel?.parentName ?? $self.parentName,
      rootName: other.rootName ?? $self.rootName,
    );
  }
}

mixin _$ChildModel on ParentModel {
  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! ChildModel || runtimeType != other.runtimeType) {
      return false;
    }
    final $self = this as ChildModel;
    return super == other && $self.childName == other.childName;
  }

  @override
  int get hashCode {
    final $self = this as ChildModel;
    return Object.hash(super.hashCode, $self.childName.hashCode);
  }

  @override
  ChildModel copyWith({
    Object? childName = $absent,
    Object? parentName = $absent,
    Object? rootName = $absent,
  }) {
    final $self = this as ChildModel;
    return ChildModel(
      childName: identical(childName, $absent)
          ? $self.childName
          : childName! as String,
      parentName: identical(parentName, $absent)
          ? $self.parentName
          : parentName as String?,
      rootName: identical(rootName, $absent)
          ? $self.rootName
          : rootName as String?,
    );
  }

  @override
  ChildModel merge(RootModel? other) {
    final $self = this as ChildModel;
    if (other == null) return $self;
    final $ChildModel = other is ChildModel ? other : null;
    final $ParentModel = other is ParentModel ? other : null;

    return ChildModel(
      childName: $ChildModel?.childName ?? $self.childName,
      parentName: $ParentModel?.parentName ?? $self.parentName,
      rootName: other.rootName ?? $self.rootName,
    );
  }
}

mixin _$ChildModel2 on ParentModel {
  @override
  ChildModel2 copyWith({
    Object? childName = $absent,
    Object? parentName = $absent,
    Object? rootName = $absent,
  }) {
    final $self = this as ChildModel2;
    return ChildModel2(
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
  ChildModel2 merge(RootModel? other) {
    final $self = this as ChildModel2;
    if (other == null) return $self;
    final $ChildModel2 = other is ChildModel2 ? other : null;
    final $ParentModel = other is ParentModel ? other : null;

    return ChildModel2(
      childName: $ChildModel2?.childName ?? $self.childName,
      parentName: $ParentModel?.parentName ?? $self.parentName,
      rootName: other.rootName ?? $self.rootName,
    );
  }
}
