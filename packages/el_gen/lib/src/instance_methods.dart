part of 'index.dart';

/// 由同库私有 mixin 提供实例方法，让基类引用仍按实际模型类型分派。
String _generateInstanceMethods(
  ClassElement model,
  List<FieldElement> fields,
  ConstantReader options, {
  String members = '',
}) {
  final name = model.name!;
  final parent = model.supertype;
  final constraint = parent == null || parent.isDartCoreObject ? '' : ' on ${parent.getDisplayString()}';
  final ancestors = <ClassElement>[];
  for (var type = parent; type != null;) {
    final ancestor = type.element;
    if (ancestor is! ClassElement) break;
    ancestors.add(ancestor);
    type = ancestor.supertype;
  }
  final copyOverride = ancestors.any(
    (parent) =>
        _hasInstanceOperation(parent, 'copyWith') ||
        parent.methods.any((method) => !method.isStatic && method.name == 'copyWith'),
  );
  // 实例覆盖必须接受父类的全部复制参数，否则经父类引用调用时会破坏契约。
  if (options.read('copyWith').boolValue || options.read('merge').boolValue) {
    final parameters = {for (final field in fields) _MirrorUtils.getConstructorParameterName(model, field)};
    for (final ancestor in ancestors.where((parent) => _hasInstanceOperation(parent, 'copyWith'))) {
      final inherited = _MirrorUtils.getFieldsByConstructor(ancestor, visitSuper: true);
      final missing = inherited
          .map((field) => _MirrorUtils.getConstructorParameterName(ancestor, field))
          .where((name) => !parameters.contains(name));
      if (missing.isNotEmpty) {
        throw InvalidGenerationSourceError('子类构造函数必须接收父类复制参数：${missing.join(', ')}。', element: model);
      }
      final parentOptions = _MirrorUtils.getElFieldAnnotation(_modelChecker, ancestor)!;
      if (parentOptions.getField('useAbsent')!.toBoolValue()! && !options.read('useAbsent').boolValue) {
        throw InvalidGenerationSourceError('子类必须保留父类的 useAbsent: true 复制参数契约。', element: model);
      }
    }
  }
  final copy = options.read('copyWith').boolValue || options.read('merge').boolValue
      ? _generateInstanceCopy(model, fields, options.read('useAbsent').boolValue, copyOverride)
      : '';
  final mergeBase = ancestors.where((parent) => _hasInstanceOperation(parent, 'merge')).lastOrNull ?? model;
  final generateMerge = options.read('merge').boolValue;
  // 子类经 on 约束继承同一个接口，避免以不同的类型参数重复实现 ElMergeModel。
  final contract = generateMerge && mergeBase == model ? ' implements ElMergeModel<$name>' : '';
  final merge = generateMerge ? _generateInstanceMerge(model, fields, mergeBase) : '';

  return '''
mixin _\$$name$constraint$contract {
  $members
  $copy
  $merge
}
''';
}

bool _hasInstanceOperation(ClassElement model, String operation) {
  final annotation = _MirrorUtils.getElFieldAnnotation(_modelChecker, model);
  return annotation?.getField(operation)?.toBoolValue() == true ||
      (operation == 'copyWith' && annotation?.getField('merge')?.toBoolValue() == true);
}

String _generateInstanceCopy(ClassElement model, List<FieldElement> fields, bool useAbsent, bool overrides) {
  final parameters = StringBuffer();
  final values = StringBuffer();
  for (final field in fields) {
    final parameter = _MirrorUtils.getConstructorParameterName(model, field);
    final self = '\$self.${field.name}';
    final type = field.type.getDisplayString();
    final nullable = _isNullable(field.type);
    if (useAbsent) {
      parameters.writeln('Object? $parameter = \$absent,');
      final provided = switch (type) {
        'double' => '($parameter! as num).toDouble()',
        'double?' => '($parameter as num?)?.toDouble()',
        'Object' => '$parameter!',
        'Object?' || 'dynamic' => parameter,
        _ => '${nullable ? parameter : '$parameter!'} as $type',
      };
      values.writeln('$parameter: identical($parameter, \$absent) ? $self : $provided,');
    } else {
      parameters.writeln('$type${nullable ? '' : '?'} $parameter,');
      values.writeln('$parameter: $parameter ?? $self,');
    }
  }

  final name = model.name!;
  if (fields.isEmpty) return '${overrides ? '@override\n' : ''}$name copyWith() => $name();';
  return '''
  ${overrides ? '@override' : ''}
  $name copyWith({$parameters}) {
    final \$self = this as $name;
    return $name($values);
  }
''';
}

String _generateInstanceMerge(ClassElement model, List<FieldElement> fields, ClassElement base) {
  final commonOwners = {base, ...base.allSupertypes.map((type) => type.element)};
  final narrowed = <InterfaceElement>{};
  final declarations = StringBuffer();
  final values = StringBuffer();
  for (final field in fields) {
    final parameter = _MirrorUtils.getConstructorParameterName(model, field);
    final storage = field.name!;
    final self = '\$self.$storage';
    final owner = field.enclosingElement as InterfaceElement;
    final common = commonOwners.contains(owner);
    if (!common && narrowed.add(owner)) {
      declarations.writeln('final \$${owner.name} = other is ${owner.name} ? other : null;');
    }
    final incoming = common ? 'other.$storage' : '\$${owner.name}?.$storage';
    final allowsNull = !common || _isNullable(field.type);
    // 只响应显式标记，保留实例样式现有的浅合并约定。
    final mergeStyle = _tryGetFieldAnnotation(field)?.getField('useMerge')?.toBoolValue() == true
        ? _resolveMergeStyle(field)
        : _MergeStyle.none;
    if (mergeStyle == _MergeStyle.none) {
      values.writeln('$parameter: $incoming${allowsNull ? ' ?? $self' : ''},');
    } else {
      final next = '\$$parameter';
      declarations.writeln('final $next = $incoming;');
      values.writeln('$parameter: ${_mergeInstanceField(field, self, next, allowsNull, mergeStyle)},');
    }
  }

  final name = model.name!;
  return '''
  @override
  $name merge(${base.name}? other) {
    final \$self = this as $name;
    if (other == null) return \$self;
    $declarations
    return $name($values);
  }
''';
}

String _mergeInstanceField(FieldElement field, String self, String next, bool allowsNull, _MergeStyle mergeStyle) {
  final nullable = _isNullable(field.type);
  final current = nullable ? '$self!' : self;
  var result = switch (mergeStyle) {
    _MergeStyle.instance => '$current.merge($next)',
    _MergeStyle.static => '${_nonNullableTypeCode(field.type)}.merge($current, $next)',
    _MergeStyle.mapUnion => '\$ElGenUtil.mergeMaps($current, $next)',
    _MergeStyle.mapModels => '\$ElGenUtil.mergeMapValues($current, $next, ElMergeModel.mergeValue)',
    _MergeStyle.mapDeep => '\$ElGenUtil.mergeMapValues($current, $next, ${_mapDeepCallback(field)})',
    _MergeStyle.none => throw StateError('没有可调用的合并方法'),
  };
  if (allowsNull) result = '$next == null ? $self : $result';
  if (nullable) result = '$self == null ? $next : ($result)';
  return result;
}
