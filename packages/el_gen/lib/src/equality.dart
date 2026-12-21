part of 'index.dart';

/// 相等判断与哈希始终使用相同字段，集合内容的比较交给纯 Dart 运行时工具。
String _generateEquality(ClassElement model, ConstantReader options) {
  if (!options.read('generateEquality').boolValue) return '';
  if (model.methods.any((method) => method.name == '==') ||
      model.fields.any((field) => !field.isStatic && field.name == 'hashCode')) {
    throw InvalidGenerationSourceError('模型已有手写相等性，请删除实现或设置 generateEquality: false。', element: model);
  }

  final owners = <ClassElement>[model];
  ClassElement? equalityParent;
  for (var parent = model.supertype; parent != null && !parent.isDartCoreObject; parent = parent.superclass) {
    final owner = parent.element;
    if (owner is! ClassElement) break;
    final annotation = _MirrorUtils.getElFieldAnnotation(_modelChecker, owner);
    if (annotation?.getField('generateEquality')?.toBoolValue() == true ||
        owner.methods.any((method) => method.name == '==')) {
      equalityParent = owner;
      break;
    }
    owners.add(owner);
  }
  final covered = equalityParent == null
      ? <InterfaceElement>{}
      : {equalityParent, ...equalityParent.allSupertypes.map((type) => type.element)};
  final fields = <String, FieldElement>{};
  for (final owner in owners) {
    final candidates = owner.unnamedConstructor == null
        ? _MirrorUtils.filterFields(owner)
        : _MirrorUtils.getFieldsByConstructor(owner, visitSuper: true);
    for (final field in candidates) {
      if (!covered.contains(field.enclosingElement)) fields.putIfAbsent(field.name!, () => field);
    }
  }

  final comparisons = <String>[if (equalityParent != null) 'super == other'];
  final hashes = <String>[equalityParent == null ? 'runtimeType' : 'super.hashCode'];
  for (final field in fields.values) {
    final name = field.name!;
    if (name.startsWith('_') && field.library != model.library) {
      throw InvalidGenerationSourceError('父类私有字段 `$name` 需要在父类生成相等性。', element: model);
    }
    final self = '\$self.$name';
    final incoming = 'other.$name';
    final type = field.type;
    final equality = _tryGetFieldAnnotation(field)?.getField('equality');
    if (equality?.getField('index')?.toIntValue() == ElFieldEquality.typedMap.index) {
      if (type is! InterfaceType || !type.isDartCoreMap || type.typeArguments.any(_isNullable)) {
        throw InvalidGenerationSourceError('typedMap 仅支持键和值均不可空的 Map 字段。', element: field);
      }
      comparisons.add('\$ElGenUtil.typedMapEquals($self, $incoming)');
      hashes.add('\$ElGenUtil.typedMapHash($self)');
      continue;
    }
    final collection =
        type is DynamicType ||
        type.isDartCoreObject ||
        type is InterfaceType &&
            [type, ...type.element.allSupertypes].any((type) => _isCollection(type) || type.element.name == 'Iterable');
    comparisons.add(collection ? '\$ElGenUtil.valueEquals($self, $incoming)' : '$self == $incoming');
    hashes.add(collection ? '\$ElGenUtil.valueHash($self)' : '$self.hashCode');
  }
  final hash = hashes.length == 1
      ? equalityParent == null
            ? 'runtimeType.hashCode'
            : 'super.hashCode'
      : hashes.length <= 20
      ? 'Object.hash(${hashes.join(', ')})'
      : 'Object.hashAll([${hashes.join(', ')}])';
  final readSelf = fields.isEmpty ? '' : 'final \$self = this as ${model.name};';
  return '''
  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! ${model.name} || runtimeType != other.runtimeType) {
      return false;
    }
    $readSelf
    return ${comparisons.isEmpty ? 'true' : comparisons.join(' && ')};
  }

  @override
  int get hashCode {
    $readSelf
    return $hash;
  }
''';
}
