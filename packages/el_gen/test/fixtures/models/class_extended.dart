import 'package:el_annotation/el_annotation.dart';

part '../generates/models/class_extended.g.dart';

// ========================================================================
// 测试继承实体类的代码生成
// ========================================================================

@ElModelGenerator.copy(generateEquality: false)
class RootModel with _$RootModel {
  final String? rootName;

  const RootModel({this.rootName});
}

@ElModelGenerator.copy(generateEquality: true)
class ParentModel extends RootModel with _$ParentModel {
  final String? parentName;

  const ParentModel({this.parentName, super.rootName});
}

@ElModelGenerator.copy()
class ChildModel extends ParentModel with _$ChildModel {
  final String childName;

  /// 如果指定父级字段，那么生成的代码将会携带父级字段
  ChildModel({required this.childName, super.parentName, super.rootName});
}

@ElModelGenerator.copy(generateEquality: false)
class ChildModel2 extends ParentModel with _$ChildModel2 {
  final String? childName;

  /// 实例方法的子类构造必须接收父类字段，才能保留父类调用契约。
  const ChildModel2({this.childName, super.parentName, super.rootName});
}
