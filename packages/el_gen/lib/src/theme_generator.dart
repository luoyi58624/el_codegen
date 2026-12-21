part of 'index.dart';

/// 只生成局部主题宿主，数据操作复用模型生成器或用户自己的 merge。
class _ThemeGenerator extends GeneratorForAnnotation<ElThemeGenerator> {
  const _ThemeGenerator() : super(inPackage: 'el_annotation');

  @override
  String generateForAnnotatedElement(Element element, ConstantReader annotation, BuildStep buildStep) {
    if (element is! ClassElement) {
      throw InvalidGenerationSourceError('@ElThemeGenerator 只能标记类声明。', element: element);
    }
    final name = element.name!;
    if (!name.endsWith('ThemeData') || name == 'ThemeData') {
      throw InvalidGenerationSourceError('局部主题数据类名必须以 ThemeData 结尾，且具有主题名称。', element: element);
    }
    if (element.isAbstract || element.typeParameters.isNotEmpty) {
      throw InvalidGenerationSourceError('局部主题须是非抽象、非泛型的数据类。', element: element);
    }
    final merge = element.getMethod('merge');
    if (!_hasInstanceOperation(element, 'merge') && (merge == null || merge.isStatic)) {
      throw InvalidGenerationSourceError('局部主题须提供 merge 方法，或使用 @ElModelGenerator.copy() 生成。', element: element);
    }
    final defaults = element.getField('defaultTheme');
    if (defaults == null || !defaults.isStatic || !defaults.isConst || defaults.type != element.thisType) {
      throw InvalidGenerationSourceError('局部主题须声明本类型的 static const defaultTheme。', element: element);
    }
    final theme = name.substring(0, name.length - 'Data'.length);
    final inherited = '_\$$theme';
    return '''
/// 为子树注入局部主题，嵌套时合并祖先的数据。
class $theme extends StatelessWidget {
  /// 创建局部主题。
  const $theme({super.key, required this.data, required this.child});

  /// 本层声明的主题数据。
  final $name data;

  /// 使用主题的子树。
  final Widget child;

  /// 读取最近的主题；没有注入时返回声明的默认主题。
  static $name of(BuildContext context) => maybeOf(context) ?? $name.defaultTheme;

  /// 读取最近的主题；没有注入时返回 null。
  static $name? maybeOf(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<$inherited>()?.data;

  @override
  Widget build(BuildContext context) =>
      $inherited(data: of(context).merge(data), child: child);
}

// 使用 InheritedTheme，让 Overlay 可以捕获已经合并的主题。
class $inherited extends InheritedTheme {
  const $inherited({required this.data, required super.child});

  final $name data;

  @override
  bool updateShouldNotify($inherited oldWidget) => data != oldWidget.data;

  @override
  Widget wrap(BuildContext context, Widget child) => $inherited(data: data, child: child);
}
''';
  }
}
