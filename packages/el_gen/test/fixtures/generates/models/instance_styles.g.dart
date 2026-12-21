// GENERATED CODE - DO NOT MODIFY BY HAND

part of '../../models/instance_styles.dart';

// **************************************************************************
// _ModelGenerator
// **************************************************************************

mixin _$InstanceCaret implements ElMergeModel<InstanceCaret> {
  InstanceCaret copyWith({double? width, String? color}) {
    final $self = this as InstanceCaret;
    return InstanceCaret(
      width: width ?? $self.width,
      color: color ?? $self.color,
    );
  }

  @override
  InstanceCaret merge(InstanceCaret? other) {
    final $self = this as InstanceCaret;
    if (other == null) return $self;

    return InstanceCaret(
      width: other.width ?? $self.width,
      color: other.color ?? $self.color,
    );
  }
}

mixin _$InstanceBase implements ElMergeModel<InstanceBase> {
  InstanceBase copyWith({
    String? label,
    InstanceCaret? shallow,
    InstanceCaret? deep,
  }) {
    final $self = this as InstanceBase;
    return InstanceBase(
      label: label ?? $self.label,
      shallow: shallow ?? $self.shallow,
      deep: deep ?? $self.deep,
    );
  }

  @override
  InstanceBase merge(InstanceBase? other) {
    final $self = this as InstanceBase;
    if (other == null) return $self;
    final $deep = other.deep;

    return InstanceBase(
      label: other.label ?? $self.label,
      shallow: other.shallow ?? $self.shallow,
      deep: $self.deep == null
          ? $deep
          : ($deep == null ? $self.deep : $self.deep!.merge($deep)),
    );
  }
}

mixin _$InstanceMiddle on InstanceBase {
  @override
  InstanceMiddle copyWith({
    String? label,
    InstanceCaret? shallow,
    InstanceCaret? deep,
    int? depth,
  }) {
    final $self = this as InstanceMiddle;
    return InstanceMiddle(
      label: label ?? $self.label,
      shallow: shallow ?? $self.shallow,
      deep: deep ?? $self.deep,
      depth: depth ?? $self.depth,
    );
  }

  @override
  InstanceMiddle merge(InstanceBase? other) {
    final $self = this as InstanceMiddle;
    if (other == null) return $self;
    final $deep = other.deep;
    final $InstanceMiddle = other is InstanceMiddle ? other : null;

    return InstanceMiddle(
      label: other.label ?? $self.label,
      shallow: other.shallow ?? $self.shallow,
      deep: $self.deep == null
          ? $deep
          : ($deep == null ? $self.deep : $self.deep!.merge($deep)),
      depth: $InstanceMiddle?.depth ?? $self.depth,
    );
  }
}

mixin _$InstanceLeaf on InstanceMiddle {
  @override
  InstanceLeaf copyWith({
    String? label,
    InstanceCaret? shallow,
    InstanceCaret? deep,
    int? depth,
    void Function(String, {int? count})? onEdit,
  }) {
    final $self = this as InstanceLeaf;
    return InstanceLeaf(
      label: label ?? $self.label,
      shallow: shallow ?? $self.shallow,
      deep: deep ?? $self.deep,
      depth: depth ?? $self.depth,
      onEdit: onEdit ?? $self.onEdit,
    );
  }

  @override
  InstanceLeaf merge(InstanceBase? other) {
    final $self = this as InstanceLeaf;
    if (other == null) return $self;
    final $deep = other.deep;
    final $InstanceMiddle = other is InstanceMiddle ? other : null;
    final $InstanceLeaf = other is InstanceLeaf ? other : null;

    return InstanceLeaf(
      label: other.label ?? $self.label,
      shallow: other.shallow ?? $self.shallow,
      deep: $self.deep == null
          ? $deep
          : ($deep == null ? $self.deep : $self.deep!.merge($deep)),
      depth: $InstanceMiddle?.depth ?? $self.depth,
      onEdit: $InstanceLeaf?.onEdit ?? $self.onEdit,
    );
  }
}

mixin _$InstanceSibling on InstanceBase {
  @override
  InstanceSibling copyWith({
    String? label,
    InstanceCaret? shallow,
    InstanceCaret? deep,
    String? color,
  }) {
    final $self = this as InstanceSibling;
    return InstanceSibling(
      label: label ?? $self.label,
      shallow: shallow ?? $self.shallow,
      deep: deep ?? $self.deep,
      color: color ?? $self.color,
    );
  }

  @override
  InstanceSibling merge(InstanceBase? other) {
    final $self = this as InstanceSibling;
    if (other == null) return $self;
    final $deep = other.deep;
    final $InstanceSibling = other is InstanceSibling ? other : null;

    return InstanceSibling(
      label: other.label ?? $self.label,
      shallow: other.shallow ?? $self.shallow,
      deep: $self.deep == null
          ? $deep
          : ($deep == null ? $self.deep : $self.deep!.merge($deep)),
      color: $InstanceSibling?.color ?? $self.color,
    );
  }
}

mixin _$InstanceTable {
  InstanceTable copyWith({
    Object? height = $absent,
    Object? maxHeight = $absent,
    Object? cell = $absent,
    Object? headerCell = $absent,
  }) {
    final $self = this as InstanceTable;
    return InstanceTable(
      height: identical(height, $absent)
          ? $self.height
          : (height! as num).toDouble(),
      maxHeight: identical(maxHeight, $absent)
          ? $self.maxHeight
          : (maxHeight as num?)?.toDouble(),
      cell: identical(cell, $absent) ? $self.cell : cell! as InstanceCaret,
      headerCell: identical(headerCell, $absent)
          ? $self._headerCell
          : headerCell as InstanceCaret?,
    );
  }
}
