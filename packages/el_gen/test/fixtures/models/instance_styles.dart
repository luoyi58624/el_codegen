import 'package:el_annotation/el_annotation.dart';

part '../generates/models/instance_styles.g.dart';

@ElModelGenerator.copy(useAbsent: false, generateEquality: false)
class InstanceCaret with _$InstanceCaret {
  const InstanceCaret({this.width, this.color});

  final double? width;
  final String? color;
}

@ElModelGenerator.copy(useAbsent: false, generateEquality: false)
class InstanceBase with _$InstanceBase {
  const InstanceBase({this.label, this.shallow, this.deep});

  final String? label;
  final InstanceCaret? shallow;
  @ElFieldGenerator(useMerge: true)
  final InstanceCaret? deep;
}

mixin _MiddleMarker {}

@ElModelGenerator.copy(useAbsent: false, generateEquality: false)
class InstanceMiddle extends InstanceBase with _MiddleMarker, _$InstanceMiddle {
  const InstanceMiddle({super.label, super.shallow, super.deep, this.depth = 1});

  final int depth;
}

@ElModelGenerator.copy(useAbsent: false, generateEquality: false)
class InstanceLeaf extends InstanceMiddle with _$InstanceLeaf {
  const InstanceLeaf({super.label, super.shallow, super.deep, super.depth, this.onEdit});

  final void Function(String text, {int? count})? onEdit;
}

@ElModelGenerator.copy(useAbsent: false, generateEquality: false)
class InstanceSibling extends InstanceBase with _$InstanceSibling {
  const InstanceSibling({super.label, super.shallow, super.deep, this.color});

  final String? color;
}

@ElModelGenerator.copy(generateEquality: false, merge: false, useAbsent: true)
class InstanceTable with _$InstanceTable {
  const InstanceTable({this.height = 10, this.maxHeight, this.cell = const InstanceCaret(), this._headerCell});

  final double height;
  final double? maxHeight;
  final InstanceCaret cell;
  final InstanceCaret? _headerCell;

  InstanceCaret get headerCell => _headerCell ?? cell;
}
