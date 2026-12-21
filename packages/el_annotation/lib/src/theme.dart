import 'package:meta/meta_meta.dart' show Target, TargetKind;

import 'model.dart' show ElModelGenerator;

/// 为局部主题数据生成可合并、可被浮层捕获的 Theme 组件。
///
/// 标记类须以 `ThemeData` 结尾，声明本类型的 `static const defaultTheme`，并提供 `merge` 方法，
/// 可配合 [ElModelGenerator] 生成数据方法。
/// 例如 `ElMenuThemeData` 会生成 `ElMenuTheme`，通过 `of` 或 `maybeOf` 读取。
/// 未注入时 `of` 返回 `defaultTheme`，`maybeOf` 返回 null。
/// 最外层从默认主题开始合并，内层沿用祖先主题，不额外注册全局或明暗配置。
@Target({TargetKind.classType})
class ElThemeGenerator {
  /// 创建局部主题组件生成标记。
  const ElThemeGenerator();
}
