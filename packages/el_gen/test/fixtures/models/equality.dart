import 'dart:typed_data';

import 'package:el_annotation/el_annotation.dart';

import 'equality_parent.dart';

part '../generates/models/equality.g.dart';

/// 普通字段、集合和动态内容的相等性样例。
@ElModelGenerator(generateEquality: true)
class EqualityValue with _$EqualityValue {
  const EqualityValue({
    this.value,
    this.items,
    this.tags,
    this.mapping,
    this.tokens,
    this.callback,
    this.bytes,
    this.sequence,
  });

  final Object? value;
  final List<int?>? items;
  final Set<num>? tags;
  final Map<Object, Object?>? mapping;

  @ElFieldGenerator(equality: ElFieldEquality.typedMap)
  final Map<Object, Object>? tokens;

  final void Function()? callback;
  final Uint8List? bytes;
  final Iterable<int>? sequence;
}

/// 未生成的中间层，其额外字段也应参与子类比较。
class EqualityMiddle extends EqualityParent {
  const EqualityMiddle({super.id, this.depth = 0});

  final int depth;
}

/// 跨库继承复用父类私有字段，保留中间层和自身字段。
@ElModelGenerator(generateEquality: true)
class EqualityChild extends EqualityMiddle with _$EqualityChild {
  const EqualityChild({super.id, super.depth, this.label});

  final String? label;
}

/// 空字段模型仍具有同类型的值相等性。
@ElModelGenerator(generateEquality: true)
class EqualityEmpty with _$EqualityEmpty {
  const EqualityEmpty();
}

/// 未启用相等性时继续使用身份判断。
@ElModelGenerator()
class EqualityIdentity with _$EqualityIdentity {
  EqualityIdentity({this.value});

  final int? value;
}

/// 父类拥有特殊比较规则，子类只追加自身的值字段。
class EqualityCustomParent {
  const EqualityCustomParent({this.code = ''});

  final String code;

  @override
  bool operator ==(Object other) =>
      other is EqualityCustomParent && runtimeType == other.runtimeType && code.length == other.code.length;

  @override
  int get hashCode => code.length.hashCode;
}

@ElModelGenerator(generateEquality: true)
class EqualityCustomChild extends EqualityCustomParent with _$EqualityCustomChild {
  const EqualityCustomChild({super.code, this.depth = 0});

  final int depth;
}
