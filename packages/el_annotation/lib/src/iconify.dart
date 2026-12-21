import 'dart:convert';

/// ElIcon 构建器与在线加载器共用的名称校验和配色规则。
abstract final class $ElIconify {
  static final _id = RegExp(r'^([a-z0-9]+(?:-[a-z0-9]+)*):([a-z0-9]+(?:-[a-z0-9]+)*)$');
  static final _fixedPaint = RegExp(r'''(?:fill|stroke|stop-color)\s*=\s*["'](?!currentColor|none)|style\s*=''');
  static final _svgRoot = RegExp(r'^(?:<\?xml[^?]*\?>\s*)?<svg(?=[\s/>])');

  /// 从图标清单读取兼容 Iconify 的服务根地址。显式配置错误时禁止改用公共服务。
  static Uri? baseUrl(Map<String, dynamic> manifest) =>
      manifest.containsKey('baseUrl') ? parseBaseUrl(manifest['baseUrl']) : null;

  /// 构建参数和运行时产物共用服务地址校验，保留镜像的路径前缀。
  static Uri parseBaseUrl(Object? value) {
    final uri = value is String ? Uri.tryParse(value.trim()) : null;
    if (uri == null ||
        (uri.scheme != 'https' && uri.scheme != 'http') ||
        uri.host.isEmpty ||
        uri.userInfo.isNotEmpty ||
        uri.hasQuery ||
        uri.hasFragment) {
      throw const FormatException('Iconify 服务地址必须是无身份信息、查询参数和片段的 HTTP(S) 地址');
    }
    return uri.path.endsWith('/') ? uri : uri.replace(path: '${uri.path}/');
  }

  /// 校验名称，不接受文件路径或任意 URL。
  static bool isValidName(String name) => _id.hasMatch(name);

  /// 只允许「集合:名称」，不把任意业务字符串拼进网络请求或文件路径。
  static Uri? uri(String name, {Uri? baseUrl}) {
    final match = _id.firstMatch(name);
    if (match == null) return null;
    final path = '${match[1]}/${match[2]}.svg';
    return baseUrl?.resolve(path) ?? Uri.https('api.iconify.design', '/$path');
  }

  /// 解析网络或构建缓存返回的 SVG 字节。
  static ({String source, bool tint, bool mixed}) parse(List<int> bytes) => parseSource(utf8.decode(bytes));

  /// 单色图标可整张着色，混色图标必须保留源码以便按主题替换 currentColor。
  static ({String source, bool tint, bool mixed}) parseSource(String text) {
    final source = text.trim();
    if (!_svgRoot.hasMatch(source)) throw const FormatException('需要完整的 SVG 图标');
    final current = source.contains('currentColor');
    final mixed = current && _fixedPaint.hasMatch(source);
    return (source: source, tint: current && !mixed, mixed: mixed);
  }
}
