import 'dart:collection';

import 'package:analyzer/dart/analysis/analysis_context_collection.dart';
import 'package:analyzer/dart/analysis/results.dart';
import 'package:analyzer/dart/ast/ast.dart';
import 'package:analyzer/dart/ast/visitor.dart';
import 'package:analyzer/dart/element/type.dart';
import 'package:analyzer/file_system/file_system.dart' show Folder;
import 'package:el_annotation/el_annotation.dart' show $ElIconify;

/// 收集宿主源码中的常量图标，以及内置组件预设的图标声明，不遍历整个依赖树。
abstract final class IconScanner {
  static final _desktopIcons = Uri.parse('package:el_ui/src/raw_components/desktop/basic/icon.dart');

  static Future<({Set<String> icons, List<String> inputs})> scan(Folder lib) async {
    final collection = AnalysisContextCollection(includedPaths: [lib.path], resourceProvider: lib.provider);
    final inputs = <String>{};
    final visitor = _IconVisitor();
    try {
      for (final context in collection.contexts) {
        final session = context.currentSession;
        Future<void> collect(String path) async {
          if (!inputs.add(path)) return;
          final result = await session.getResolvedUnit(path);
          if (result is! ResolvedUnitResult) throw StateError('无法分析图标来源：$path');
          result.unit.accept(visitor);
        }

        for (final path in context.contextRoot.analyzedFiles()) {
          if (path.endsWith('.dart')) await collect(path);
        }
        // 预设通过 getter 间接返回 ElIcon；业务代码只引用了平台图标，不会直接出现图标名。
        if (visitor.usesComponents) {
          final path = session.uriConverter.uriToPath(_desktopIcons);
          if (path != null && lib.provider.getFile(path).exists) await collect(path);
        }
      }
      return (icons: visitor.icons, inputs: inputs.toList());
    } finally {
      await collection.dispose();
    }
  }
}

class _IconVisitor extends RecursiveAstVisitor<void> {
  final icons = SplayTreeSet<String>();
  bool usesComponents = false;

  @override
  void visitImportDirective(ImportDirective node) {
    _checkComponents(node.uri.stringValue);
    super.visitImportDirective(node);
  }

  @override
  void visitExportDirective(ExportDirective node) {
    _checkComponents(node.uri.stringValue);
    super.visitExportDirective(node);
  }

  void _checkComponents(String? uri) {
    if (uri == 'package:el_ui/components.dart' || uri == 'package:el_ui/raw_components.dart') usesComponents = true;
  }

  @override
  void visitInstanceCreationExpression(InstanceCreationExpression node) {
    // isConst 同时覆盖显式 const 和外层常量上下文，不能只判断参数是否为字符串字面量。
    if (node.isConst && node.constructorName.name?.name == 'iconify') _collect(node.staticType, node.argumentList);
    super.visitInstanceCreationExpression(node);
  }

  @override
  void visitDotShorthandConstructorInvocation(DotShorthandConstructorInvocation node) {
    if (node.isConst && node.constructorName.name == 'iconify') _collect(node.staticType, node.argumentList);
    super.visitDotShorthandConstructorInvocation(node);
  }

  void _collect(DartType? type, ArgumentList arguments) {
    if (type is! InterfaceType || type.element.name != 'ElIcon') return;
    if (type.element.library.uri.toString() != 'package:el_ui/src/widgets/base/icon/index.dart') return;
    // 构建器无法执行应用的自定义加载函数，绝不能把私有名称交给默认后端。
    for (final arg in arguments.arguments.whereType<NamedArgument>()) {
      if (arg.name.lexeme == 'loader' && arg.argumentExpression.computeConstantValue()?.value?.isNull != true) return;
    }
    final child = arguments.arguments.whereType<Expression>().firstOrNull;
    final name = child?.computeConstantValue()?.value?.toStringValue()?.trim();
    if (name != null && $ElIconify.isValidName(name)) icons.add(name);
  }
}
