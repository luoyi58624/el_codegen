import 'package:el_annotation/el_annotation.dart';

part '../generates/models/animal.g.dart';

@ElModelGenerator.all()
class AnimalModel with _$AnimalModel implements ElSerializeModel {
  /// 生成器提供的默认模型。
  static final AnimalModel defaultModel = _$AnimalModel.defaultModel;

  /// 从 JSON 创建模型。
  factory AnimalModel.fromJson(Map<String, dynamic>? json) => _$AnimalModel.fromJson(json);

  final String? name;
  final String? type;

  const AnimalModel({this.name, this.type});

  AnimalModel.name({this.name, this.type});

  @override
  AnimalModel fromJson(Map<String, dynamic>? json) => _$AnimalModel.fromJson(json);

  @override
  Map<String, dynamic> toJson() => _toJsonAnimalModel();
}
