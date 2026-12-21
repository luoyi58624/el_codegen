// GENERATED CODE - DO NOT MODIFY BY HAND

part of '../../models/collection_merge.dart';

// **************************************************************************
// _ModelGenerator
// **************************************************************************

mixin _$CollectionMergeModel implements ElMergeModel<CollectionMergeModel> {
  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! CollectionMergeModel || runtimeType != other.runtimeType) {
      return false;
    }
    final $self = this as CollectionMergeModel;
    return $ElGenUtil.valueEquals($self.vars, other.vars) &&
        $ElGenUtil.valueEquals($self.styles, other.styles) &&
        $ElGenUtil.valueEquals($self.counts, other.counts) &&
        $ElGenUtil.valueEquals($self.plain, other.plain);
  }

  @override
  int get hashCode {
    final $self = this as CollectionMergeModel;
    return Object.hash(
      runtimeType,
      $ElGenUtil.valueHash($self.vars),
      $ElGenUtil.valueHash($self.styles),
      $ElGenUtil.valueHash($self.counts),
      $ElGenUtil.valueHash($self.plain),
    );
  }

  CollectionMergeModel copyWith({
    Object? vars = $absent,
    Object? styles = $absent,
    Object? counts = $absent,
    Object? plain = $absent,
  }) {
    final $self = this as CollectionMergeModel;
    return CollectionMergeModel(
      vars: identical(vars, $absent)
          ? $self.vars
          : vars as Map<String, Object>?,
      styles: identical(styles, $absent)
          ? $self.styles
          : styles as Map<String, AnimalModel>?,
      counts: identical(counts, $absent)
          ? $self.counts
          : counts! as Map<String, int>,
      plain: identical(plain, $absent)
          ? $self.plain
          : plain as Map<String, int>?,
    );
  }

  @override
  CollectionMergeModel merge(CollectionMergeModel? other) {
    final $self = this as CollectionMergeModel;
    if (other == null) return $self;
    final $vars = other.vars;
    final $styles = other.styles;
    final $counts = other.counts;

    return CollectionMergeModel(
      vars: $self.vars == null
          ? $vars
          : ($vars == null
                ? $self.vars
                : $ElGenUtil.mergeMapValues(
                    $self.vars!,
                    $vars,
                    ElMergeModel.mergeValue,
                  )),
      styles: $self.styles == null
          ? $styles
          : ($styles == null
                ? $self.styles
                : $ElGenUtil.mergeMapValues(
                    $self.styles!,
                    $styles,
                    (a, b) => a.merge(b),
                  )),
      counts: $ElGenUtil.mergeMaps($self.counts, $counts),
      plain: other.plain ?? $self.plain,
    );
  }
}

mixin _$SlotFieldModel implements ElMergeModel<SlotFieldModel> {
  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! SlotFieldModel || runtimeType != other.runtimeType) {
      return false;
    }
    final $self = this as SlotFieldModel;
    return $ElGenUtil.valueEquals($self.width, other.width) &&
        $ElGenUtil.valueEquals($self.anyValue, other.anyValue) &&
        $ElGenUtil.valueEquals($self.dyn, other.dyn);
  }

  @override
  int get hashCode {
    final $self = this as SlotFieldModel;
    return Object.hash(
      runtimeType,
      $ElGenUtil.valueHash($self.width),
      $ElGenUtil.valueHash($self.anyValue),
      $ElGenUtil.valueHash($self.dyn),
    );
  }

  SlotFieldModel copyWith({
    Object? width = $absent,
    Object? anyValue = $absent,
    Object? dyn = $absent,
  }) {
    final $self = this as SlotFieldModel;
    return SlotFieldModel(
      width: identical(width, $absent) ? $self.width : width,
      anyValue: identical(anyValue, $absent) ? $self.anyValue : anyValue!,
      dyn: identical(dyn, $absent) ? $self.dyn : dyn,
    );
  }

  @override
  SlotFieldModel merge(SlotFieldModel? other) {
    final $self = this as SlotFieldModel;
    if (other == null) return $self;

    return SlotFieldModel(
      width: other.width ?? $self.width,
      anyValue: other.anyValue,
      dyn: other.dyn ?? $self.dyn,
    );
  }
}
