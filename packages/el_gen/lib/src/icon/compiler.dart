import 'dart:convert';
import 'dart:io';

import 'package:el_annotation/el_annotation.dart' show $ElIconify;
import 'package:http/http.dart' as http;
import 'package:pool/pool.dart';
import 'package:vector_graphics_compiler/vector_graphics_compiler.dart' as vg;

/// 只缓存通过编译的 SVG 原文，构建时始终使用当前版本的矢量编码器。
class IconCompiler {
  IconCompiler(this.cache, this.client, {this.baseUrl});

  final Directory cache;
  final http.Client client;
  final Uri? baseUrl;

  /// 限制对 Iconify 的并发请求数，保持输出顺序与扫描结果一致。
  Future<String> compile(Set<String> icons) async {
    // 动态图标也要沿用构建时的来源，即使当前没有任何静态图标。
    final result = <String, Object>{if (baseUrl != null) 'baseUrl': baseUrl.toString()};
    if (icons.isEmpty) return jsonEncode(result);
    // 保留默认服务的旧缓存，私有镜像按根地址隔离同名文件。
    final directory = baseUrl == null
        ? cache
        : Directory.fromUri(cache.uri.resolve('${base64Url.encode(utf8.encode(baseUrl.toString()))}/'));
    await directory.create(recursive: true);
    final pool = Pool(6);
    try {
      result.addEntries(await Future.wait(icons.map((name) => pool.withResource(() => _compile(name, directory)))));
      return jsonEncode(result);
    } finally {
      await pool.close();
    }
  }

  Future<MapEntry<String, Object>> _compile(String name, Directory directory) async {
    final uri = $ElIconify.uri(name, baseUrl: baseUrl)!;
    final file = File.fromUri(directory.uri.resolve('${name.replaceFirst(':', '--')}.svg'));
    try {
      final cached = await file.exists();
      final bytes = cached
          ? await file.readAsBytes()
          : await client.readBytes(uri).timeout(const Duration(seconds: 15));
      final svg = $ElIconify.parse(bytes);
      final vec = vg.encodeSvg(
        xml: svg.source,
        debugName: name,
        enableClippingOptimizer: false,
        enableMaskingOptimizer: false,
        enableOverdrawOptimizer: false,
      );
      if (!cached) await file.writeAsBytes(bytes);
      // 混色图标需要按运行时主题替换 currentColor，不能固化为编译时的黑色。
      return MapEntry(name, svg.mixed ? {'svg': svg.source} : {'vec': base64Encode(vec), 'tint': svg.tint});
    } catch (error) {
      throw StateError('ElIcon 静态图标 $name 编译失败（$uri）：$error');
    }
  }
}
