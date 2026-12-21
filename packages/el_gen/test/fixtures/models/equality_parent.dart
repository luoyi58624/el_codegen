import 'package:el_annotation/el_annotation.dart';

part '../generates/models/equality_parent.g.dart';

/// 私有字段的相等性由所属库生成，供其他库的子类复用。
@ElModelGenerator(generateEquality: true)
class EqualityParent with _$EqualityParent {
  const EqualityParent({this._id});

  final String? _id;
}
