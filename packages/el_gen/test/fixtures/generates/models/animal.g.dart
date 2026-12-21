// GENERATED CODE - DO NOT MODIFY BY HAND

part of '../../models/animal.dart';

// **************************************************************************
// _ModelGenerator
// **************************************************************************

mixin _$AnimalModel implements ElMergeModel<AnimalModel> {
  static const AnimalModel defaultModel = AnimalModel();

  static AnimalModel fromJson(Map<String, dynamic>? json) {
    if (json == null) return defaultModel;
    return AnimalModel(
      name: $ElGenUtil.readString(json, "name", "name"),
      type: $ElGenUtil.readString(json, "type", "type"),
    );
  }

  Map<String, dynamic> _toJsonAnimalModel() {
    final $self = this as AnimalModel;
    return {"name": $self.name, "type": $self.type};
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! AnimalModel || runtimeType != other.runtimeType) {
      return false;
    }
    final $self = this as AnimalModel;
    return $self.name == other.name && $self.type == other.type;
  }

  @override
  int get hashCode {
    final $self = this as AnimalModel;
    return Object.hash(runtimeType, $self.name.hashCode, $self.type.hashCode);
  }

  AnimalModel copyWith({Object? name = $absent, Object? type = $absent}) {
    final $self = this as AnimalModel;
    return AnimalModel(
      name: identical(name, $absent) ? $self.name : name as String?,
      type: identical(type, $absent) ? $self.type : type as String?,
    );
  }

  @override
  AnimalModel merge(AnimalModel? other) {
    final $self = this as AnimalModel;
    if (other == null) return $self;

    return AnimalModel(
      name: other.name ?? $self.name,
      type: other.type ?? $self.type,
    );
  }
}
