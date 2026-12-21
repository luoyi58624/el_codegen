// GENERATED CODE - DO NOT MODIFY BY HAND

part of '../../models/equality.dart';

// **************************************************************************
// _ModelGenerator
// **************************************************************************

mixin _$EqualityValue {
  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! EqualityValue || runtimeType != other.runtimeType) {
      return false;
    }
    final $self = this as EqualityValue;
    return $ElGenUtil.valueEquals($self.value, other.value) &&
        $ElGenUtil.valueEquals($self.items, other.items) &&
        $ElGenUtil.valueEquals($self.tags, other.tags) &&
        $ElGenUtil.valueEquals($self.mapping, other.mapping) &&
        $ElGenUtil.typedMapEquals($self.tokens, other.tokens) &&
        $self.callback == other.callback &&
        $ElGenUtil.valueEquals($self.bytes, other.bytes) &&
        $ElGenUtil.valueEquals($self.sequence, other.sequence);
  }

  @override
  int get hashCode {
    final $self = this as EqualityValue;
    return Object.hash(
      runtimeType,
      $ElGenUtil.valueHash($self.value),
      $ElGenUtil.valueHash($self.items),
      $ElGenUtil.valueHash($self.tags),
      $ElGenUtil.valueHash($self.mapping),
      $ElGenUtil.typedMapHash($self.tokens),
      $self.callback.hashCode,
      $ElGenUtil.valueHash($self.bytes),
      $ElGenUtil.valueHash($self.sequence),
    );
  }
}

mixin _$EqualityChild on EqualityMiddle {
  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! EqualityChild || runtimeType != other.runtimeType) {
      return false;
    }
    final $self = this as EqualityChild;
    return super == other &&
        $self.depth == other.depth &&
        $self.label == other.label;
  }

  @override
  int get hashCode {
    final $self = this as EqualityChild;
    return Object.hash(
      super.hashCode,
      $self.depth.hashCode,
      $self.label.hashCode,
    );
  }
}

mixin _$EqualityEmpty {
  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! EqualityEmpty || runtimeType != other.runtimeType) {
      return false;
    }

    return true;
  }

  @override
  int get hashCode {
    return runtimeType.hashCode;
  }
}

mixin _$EqualityIdentity {}

mixin _$EqualityCustomChild on EqualityCustomParent {
  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! EqualityCustomChild || runtimeType != other.runtimeType) {
      return false;
    }
    final $self = this as EqualityCustomChild;
    return super == other && $self.depth == other.depth;
  }

  @override
  int get hashCode {
    final $self = this as EqualityCustomChild;
    return Object.hash(super.hashCode, $self.depth.hashCode);
  }
}
