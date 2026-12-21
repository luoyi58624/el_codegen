import 'package:el_annotation/el_annotation.dart';

import 'animal.dart';
import 'class_extended.dart';

part '../generates/models/user.g.dart';

@ElModelGenerator.all()
class UserModel extends ChildModel2 with _$UserModel implements ElSerializeModel<UserModel> {
  /// 生成器提供的默认模型。
  static final UserModel defaultModel = _$UserModel.defaultModel;

  final String? username;
  final int? age;
  final int? count;
  @ElFieldGenerator(useMerge: true)
  final UserModel? child;
  final List<UserModel>? children;
  final Map<String, AnimalModel>? animalMap;
  final Map? mapField;

  @ElDateTimeSerialize()
  final DateTime? startDate;

  @ElDateTimeSerialize()
  final DateTime? endDate;

  const UserModel({
    this.username,
    this.age,
    this.count,
    this.child,
    this.children,
    this.animalMap,
    this.mapField,
    this.startDate,
    this.endDate,
    super.childName,
    super.parentName,
    super.rootName,
  });

  /// JSON 工厂复用同库私有 mixin 的生成实现。
  factory UserModel.fromJson(Map<String, dynamic>? json) => _$UserModel.fromJson(json);

  @override
  UserModel fromJson(Map<String, dynamic>? json) => _$UserModel.fromJson(json);

  @override
  Map<String, dynamic> toJson() => _toJsonUserModel();
}
