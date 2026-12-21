import 'dart:convert';
import 'dart:io';

import 'package:analyzer/file_system/overlay_file_system.dart';
import 'package:analyzer/file_system/physical_file_system.dart';
import 'package:el_gen/src/icon/compiler.dart';
import 'package:el_gen/src/icon/scanner.dart';
import 'package:el_gen/src/icon/transformer.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:test/test.dart';

void main() {
  late Directory root;
  setUp(() {
    root = (Directory('.temp')..createSync()).createTempSync('icon_');
  });
  tearDown(() => root.delete(recursive: true));

  test('仅收集真实的常量 ElIcon.iconify，不收集内联 SVG、自定义加载器或同名类', () async {
    final provider = OverlayResourceProvider(PhysicalResourceProvider.INSTANCE);
    void write(String path, String text) {
      provider.setOverlay(File.fromUri(root.absolute.uri.resolve(path)).path, content: text, modificationStamp: 1);
    }

    // 生成器是纯 Dart 包，用最小的声明验证库身份，不导入 Flutter SDK。
    write('pubspec.yaml', 'name: demo\nenvironment:\n  sdk: ^3.14.0\n');
    write(
      '.dart_tool/package_config.json',
      jsonEncode({
        'configVersion': 2,
        'packages': [
          for (final name in ['el_ui', 'demo'])
            {
              'name': name,
              'rootUri': name == 'demo' ? '../' : '../el_ui/',
              'packageUri': 'lib/',
              'languageVersion': '3.14',
            },
        ],
      }),
    );
    write('el_ui/lib/src/widgets/base/icon/index.dart', '''
class ElIcon {
  const ElIcon(Object? glyph);
  const ElIcon.iconify(String name, {Future<String> Function(String)? loader});
  const ElIcon.svg(String source);
}
''');
    write('el_ui/lib/widgets.dart', "export 'src/widgets/base/icon/index.dart';");
    write('el_ui/lib/components.dart', "export 'src/raw_components/desktop/basic/icon.dart';");
    write('el_ui/lib/src/raw_components/desktop/basic/icon.dart', '''
import 'package:el_ui/widgets.dart';
class ElDesktopPlatformIcons {
  ElIcon get close => const ElIcon.iconify('fluent:dismiss-16-regular');
  ElIcon get home => const ElIcon.iconify('mdi:home');
}
''');
    write('el_ui/lib/other.dart', "import 'widgets.dart'; const ignored = ElIcon.iconify('other:ignored');");
    write('lib/main.dart', r'''
import 'package:el_ui/widgets.dart' as ui;
import 'package:el_ui/components.dart';
part 'part.dart';
final close = ElDesktopPlatformIcons().close;
class ElIcon { const ElIcon.iconify(String name); }
Future<String> privateLoader(String name) async => '<svg/>';
const prefix = 'mdi';
const home = '$prefix:home';
const icons = [
  ui.ElIcon.iconify(' mdi:home '), ui.ElIcon.iconify(home), ui.ElIcon.iconify('$prefix:close'),
  ui.ElIcon(null), ui.ElIcon('font:skip'), ui.ElIcon.iconify('https://invalid'), ElIcon.iconify('other:fake'),
  ui.ElIcon.svg('svg:skip'), ui.ElIcon.svg('<svg/>'),
  ui.ElIcon.iconify('private:never-upload', loader: privateLoader),
  ui.ElIcon.iconify('mdi:menu', loader: null),
];
const ui.ElIcon shortcut = .iconify('mdi:star');
const ui.ElIcon local = .svg('private:source');
const ui.ElIcon secret = .iconify('private:secret', loader: privateLoader);
final explicit = const ui.ElIcon.iconify('logos:flutter');
final dynamicLiteral = ui.ElIcon.iconify('mdi:dynamic');
const dynamicId = 'mdi:dynamic-id';
final dynamicWithConstant = ui.ElIcon.iconify(dynamicId);
ui.ElIcon menu(String id) => ui.ElIcon.iconify(id);
// const ui.ElIcon.iconify('mdi:comment');
''');
    write('lib/part.dart', "part of 'main.dart'; const settings = ui.ElIcon.iconify('lucide:settings');");
    write('test/ignored.dart', "import 'package:el_ui/widgets.dart'; const ignored = ElIcon.iconify('test:icon');");
    final scan = await IconScanner.scan(provider.getFolder(root.absolute.path).getFolder('lib'));
    expect(scan.icons.toList(), [
      'fluent:dismiss-16-regular',
      'logos:flutter',
      'lucide:settings',
      'mdi:close',
      'mdi:home',
      'mdi:menu',
      'mdi:star',
    ]);
    expect(scan.inputs, hasLength(3));
    expect(scan.inputs.map((path) => path.replaceAll(r'\', '/')), contains(endsWith('/desktop/basic/icon.dart')));
  });

  test('单色与固有色编译为矢量数据，混色保留源码，重复构建可离线复用', () async {
    final requests = <Uri>[];
    const mono = '<path fill="currentColor" d="M0 0H5V10Z"/>';
    const fixed = '<path fill="#f00" d="M5 0H10V10Z"/>';
    final client = MockClient((request) async {
      requests.add(request.url);
      final paths = switch (request.url.path) {
        '/set/mono.svg' => mono,
        '/set/brand.svg' => fixed,
        _ => mono + fixed,
      };
      return http.Response('<svg viewBox="0 0 10 10">$paths</svg>', 200);
    });
    final compiler = IconCompiler(root, client);
    const icons = {'set:mono', 'set:brand', 'set:mixed'};
    final output = await compiler.compile(icons);
    final bundle = jsonDecode(output) as Map;
    expect(bundle['set:mono']['tint'], isTrue);
    expect(bundle['set:brand']['tint'], isFalse);
    expect(base64Decode(bundle['set:mono']['vec']), isNotEmpty);
    expect(bundle['set:mixed'], {'svg': '<svg viewBox="0 0 10 10">$mono$fixed</svg>'});
    expect(await compiler.compile(icons), output);
    expect(
      requests,
      unorderedEquals([
        for (final id in ['mono', 'brand', 'mixed']) Uri.https('api.iconify.design', '/set/$id.svg'),
      ]),
    );
    expect(await compiler.compile({}), '{}');
  });

  test('包内空模板保持不变，Debug 只输出 pubspec 指定的服务地址', () async {
    final input = File.fromUri(root.uri.resolve('input.json'));
    final output = File.fromUri(root.uri.resolve('output.json'));
    final args = ['--input=${input.path}', '--output=${output.path}'];
    await input.writeAsString('{}');
    await IconTransformer.run([...args, 'base-url=https://icons.example.org/v2'], debug: true);
    expect(jsonDecode(await output.readAsString()), {'baseUrl': 'https://icons.example.org/v2/'});
    expect(await input.readAsString(), '{}');
    expect(await File('${output.path}.d').exists(), isFalse);

    await IconTransformer.run(args, debug: true);
    expect(jsonDecode(await output.readAsString()), isEmpty);
  });

  test('服务地址只能传一次且必须使用 base-url=地址，不兼容长选项或拼错的参数', () async {
    final output = File.fromUri(root.uri.resolve('output.json'));
    final args = ['--output=${output.path}'];
    for (final invalid in [
      ['--base-url=https://example.org'],
      ['base_url=https://example.org'],
      ['base-url', 'https://example.org'],
      ['base-url=https://example.org', 'base-url=https://another.example.org'],
    ]) {
      await expectLater(IconTransformer.run([...args, ...invalid], debug: true), throwsFormatException);
    }
    expect(await output.exists(), isFalse);
  });

  test('手动执行转换器不需要宿主 JSON，错误地址在扫描前拒绝', () async {
    final output = File.fromUri(root.uri.resolve('output.json'));
    final args = ['--output=${output.path}'];
    for (final debug in [true, false]) {
      for (final bad in ['', 'host', 'ftp://host', 'https://u:p@host', 'https://host?a=x', 'https://host#fragment']) {
        await expectLater(IconTransformer.run([...args, 'base-url=$bad'], debug: debug), throwsFormatException);
      }
    }
    expect(await output.exists(), isFalse);
    await IconTransformer.run(['base-url=https://example.org', ...args], debug: true);
    expect(jsonDecode(await output.readAsString()), {'baseUrl': 'https://example.org/'});
  });

  test('旧版 JSON 镜像配置必须提示迁移，不将私有名称发送到公共服务', () async {
    final input = File.fromUri(root.uri.resolve('input.json'));
    final output = File.fromUri(root.uri.resolve('output.json'));
    final args = ['--input=${input.path}', '--output=${output.path}'];
    await input.writeAsString('{"baseUrl":"https://old.example.org"}');
    for (final debug in [true, false]) {
      await expectLater(
        IconTransformer.run(args, debug: debug),
        throwsA(isA<FormatException>().having((e) => e.message, 'message', contains('base-url='))),
      );
    }
    expect(await output.exists(), isFalse);
  });

  test('私有服务按根路径隔离缓存，纯动态调用也保留服务地址', () async {
    final requests = <Uri>[];
    final client = MockClient((request) async {
      requests.add(request.url);
      return http.Response('<svg viewBox="0 0 10 10"><path fill="currentColor" d="M0 0H5V10Z"/></svg>', 200);
    });
    final custom = IconCompiler(root, client, baseUrl: Uri.parse('https://example.org/v1/icons/'));
    const names = {'mdi:home'};
    await IconCompiler(root, client).compile(names);
    final data = jsonDecode(await custom.compile(names)) as Map;
    expect(data['baseUrl'], 'https://example.org/v1/icons/');
    expect(data['mdi:home']['tint'], true);
    expect(jsonDecode(await custom.compile({})), {'baseUrl': data['baseUrl']});
    await custom.compile(names);
    expect(requests, [
      Uri.parse('https://api.iconify.design/mdi/home.svg'),
      Uri.parse('https://example.org/v1/icons/mdi/home.svg'),
    ]);
  });

  test('下载或解析失败会标明图标名，不将错误响应写入缓存', () async {
    var attempts = 0;
    final compiler = IconCompiler(
      root,
      MockClient((_) async => http.Response('not an svg', ++attempts == 1 ? 404 : 200)),
    );
    for (var i = 0; i < 2; i++) {
      await expectLater(
        compiler.compile({'mdi:missing'}),
        throwsA(isA<StateError>().having((e) => e.message, 'message', contains('mdi:missing'))),
      );
    }
    expect(root.listSync(), isEmpty);
    expect(attempts, 2);
  });
}
