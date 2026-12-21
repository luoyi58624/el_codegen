import 'dart:convert';
import 'dart:io';

import 'package:analyzer/file_system/physical_file_system.dart';
import 'package:args/args.dart';
import 'package:el_annotation/el_annotation.dart' show $ElIconify;
import 'package:http/http.dart' as http;

import 'compiler.dart';
import 'scanner.dart';

/// 使用 el_ui 自带的空模板生成图标包，不在宿主源码目录创建文件。
abstract final class IconTransformer {
  /// 服务地址仅来自转换器参数，Debug 和发布模式写入相同的运行时配置。
  static Future<void> run(List<String> arguments, {required bool debug}) async {
    final parser = ArgParser()
      ..addOption('input', help: 'Flutter 自动传入的包资源模板，手动执行时可省略')
      ..addOption('output', mandatory: true);
    final args = parser.parse(arguments);
    final output = File(args.option('output')!);
    // Flutter 负责输入、输出选项；宿主只传一个可选的 key=value 配置项。
    const prefix = 'base-url=';
    final baseUrl = switch (args.rest) {
      [] => null,
      [final value] when value.startsWith(prefix) => $ElIconify.parseBaseUrl(value.substring(prefix.length)),
      _ => throw const FormatException('图标服务地址只能指定一次，请使用 base-url=https://icons.example.com'),
    };
    if (args.option('input') case final path?) {
      // 旧配置不能静默失效，否则私有图标名可能被发送到公共服务。
      final template = jsonDecode(await File(path).readAsString());
      if (template is! Map || template.isNotEmpty) {
        throw const FormatException('请改用 packages/el_ui/assets/el_icons.json，并在 pubspec.yaml 的 args 中指定 base-url=服务地址');
      }
    }

    if (debug) {
      // 不扫描源码、不联网，只提供运行时所需的服务地址。
      await output.writeAsString(jsonEncode({if (baseUrl != null) 'baseUrl': baseUrl.toString()}));
      return;
    }

    // Flutter 会将输入复制到临时目录，工作目录才是宿主应用。
    final lib = PhysicalResourceProvider.INSTANCE.getFolder(Directory('lib').absolute.path);
    final scan = await IconScanner.scan(lib);
    final client = http.Client();
    try {
      final compiler = IconCompiler(Directory('.dart_tool/el_gen/icons'), client, baseUrl: baseUrl);
      await output.writeAsString(await compiler.compile(scan.icons));
      // 将源文件加入 Flutter 增量构建依赖；路径可能包含空格和 Windows 分隔符。
      String escape(String path) => path.replaceAll(r'\', r'\\').replaceAll(' ', r'\ ');
      await File('${output.path}.d').writeAsString('${escape(output.path)}: ${scan.inputs.map(escape).join(' ')}');
    } finally {
      client.close();
    }
  }
}
