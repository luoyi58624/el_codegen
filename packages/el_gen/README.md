# el_gen

`el_gen` 是开发期工具。**打包图标用 Flutter 的资源转换器，生成 Dart 代码用 `build_runner`**。两者独立，应用只用图标时不需要安装或运行 `build_runner`。

| 需求 | 入口 | 产物 |
| --- | --- | --- |
| [离线使用 Iconify 图标](#图标打包) | `el_gen:icons` | 构建产物中的 `packages/el_ui/assets/el_icons.json` |
| [复制、合并、比较和序列化模型](#模型生成) | `el_gen:model` · `@ElModelGenerator` | 私有 mixin `_$类名` |
| [在示例页展示类的源码](#源码提取) | `el_gen:source_generator` · `@ElSourceGenerator` | 返回源码的 `String` getter |
| [为子树提供可合并的主题](#局部主题生成) | `el_gen:theme` · `@ElThemeGenerator` | 与 `*ThemeData` 对应的 `*Theme` 组件 |

首次使用注解时，先完成 [Dart 代码生成配置](#dart-代码生成)。

## 图标打包

### 接入宿主应用

在使用 `el_ui` 的 Flutter 宿主应用中，只需将下面的配置合并进 `pubspec.yaml`。`el_ui` 已提供[空模板](https://github.com/luoyi58624/el/blob/HEAD/packages/el_ui/lib/assets/el_icons.json)，**宿主不用创建或维护 JSON 文件**。保持包资源路径不变，运行时会按这个路径查找。可对照仓库的 [example](https://github.com/luoyi58624/el/blob/HEAD/example/pubspec.yaml)。

```yaml
dev_dependencies:
  el_gen: ^0.0.9

flutter:
  assets:
    - path: packages/el_ui/assets/el_icons.json
      transformers:
        - package: el_gen:icons
```

执行 `flutter pub get`，然后按目标平台正常打包，例如 `flutter build web --release`。Flutter 调用 [bin/icons.dart](bin/icons.dart) 转换**构建产物**；输入文件不会被改写，也不需要维护图标清单。

### 自定义 Iconify 服务

需要自建镜像时，在宿主 `pubspec.yaml` 中使用 [Flutter 资源转换器的 args](https://docs.flutter.dev/ui/assets/asset-transformation#passing-arguments-to-asset-transformers)：

```yaml
flutter:
  assets:
    - path: packages/el_ui/assets/el_icons.json
      transformers:
        - package: el_gen:icons
          args:
            - base-url=https://icons.example.com/v1
```

服务地址只接受一个 `base-url=地址` 字符串。省略 `args` 时使用 `https://api.iconify.design`。修改 `pubspec.yaml` 后重新构建，不要只做热重载。

**旧版迁移：** 将 `path` 改为 `packages/el_ui/assets/el_icons.json`，把旧 JSON 的 `baseUrl` 改成上述 `args` 下的 `base-url=地址`，然后删除宿主自建的 `assets/el_icons.json`。转换器不会再从模板读取地址，传入非空配置会提示迁移。

构建器和运行时都会从 `https://icons.example.com/v1/mdi/home.svg` 获取 `mdi:home`。构建缓存按服务地址隔离；即使只使用动态图标，产物也会保留 `baseUrl`。此地址会随应用分发，不允许包含凭据、查询参数或片段。配置无效、下载失败时不会自动换用公共站点。

对于非标准路径、鉴权请求或 JSON 接口，可使用 [ElIcon.iconify 的 loader](https://github.com/luoyi58624/el/blob/HEAD/packages/el_ui/lib/src/widgets/base/icon/README.md#自定义后端)。构建器不运行应用代码，带自定义回调的调用点即使为 `const` 也不收集。该限制仅针对该调用点，不影响其他使用默认服务的同名图标。

### 哪些图标会进包

**只收集没有自定义加载器的常量 `ElIcon.iconify`，运行时按图标名复用。** 默认构造接收字体图标，`ElIcon.svg` 的源码由应用直接持有，两者都不会触发下载。例如应用的 `lib/` 中有以下代码：

```dart
import 'package:el_ui/widgets.dart' show ElIcon;
import 'package:flutter/widgets.dart' show Row;

const homeId = 'mdi:home';
const home = ElIcon.iconify(homeId);                         // 常量上下文，收集 mdi:home
final user = const ElIcon.iconify('lucide:user');            // 显式 const，收集 lucide:user
const actions = Row(children: [ElIcon.iconify('mdi:plus')]); // 外层 const，也收集
final menu = ElIcon.iconify('mdi:menu');                     // 只有字符串是常量，不收集
final sameHome = ElIcon.iconify(homeId);                     // 不收集，但运行时复用 mdi:home
```

上例只打包 `mdi:home`、`lucide:user` 和 `mdi:plus`。如果服务端随后下发 `mdi:home`，`ElIcon.iconify(menuItem.icon)` 也能离线显示；下发 `mdi:menu` 则需要缓存或联网。`IconData`、`null`、无效名称和同名的其他类不参与收集。

### 从源码到包内资源

1. **扫描。** Profile / Release 下，[扫描器](lib/src/icon/scanner.dart) 用 Dart analyzer 解析宿主 `lib/` 的语法树，核对 `ElIcon` 的真实声明，求出常量字符串并按 `图标集:图标名` 去重、排序。它不分析测试目录或整个依赖树，也不等同于编译器的代码裁剪。
2. **补齐平台预设。** 如果宿主源码直接导入或导出 `package:el_ui/components.dart` 或 `package:el_ui/raw_components.dart`，还会扫描[内置桌面图标声明](https://github.com/luoyi58624/el/blob/HEAD/packages/el_ui/lib/src/raw_components/desktop/basic/icon.dart)。因此即使业务只用了 `context.el.platformIcons.close`，也会收集该文件里整套常量图标，而不是只收集关闭图标。
3. **取 SVG。** [编译器](lib/src/icon/compiler.dart) 先找宿主的 `.dart_tool/el_gen/icons/`，未命中才从 Iconify 下载。例如 `mdi:home` 对应 `https://api.iconify.design/mdi/home.svg`，缓存文件为 `mdi--home.svg`。只缓存编译成功的 SVG 原文，下次转换用当前编码器重新编译。
4. **写入资源。** 输出是按名称索引的 JSON，不是 TTF。转换器还会写出 `.d` 依赖文件，让 Flutter 增量构建能追踪扫描过的 Dart 文件。

| SVG 配色 | JSON 条目 | 运行时处理 |
| --- | --- | --- |
| 仅 `currentColor` | `{"vec":"…","tint":true}` | 解码矢量字节，整图按主题着色 |
| 固定配色 | `{"vec":"…","tint":false}` | 解码矢量字节，保留原色 |
| `currentColor` 与固定色混用 | `{"svg":"<svg …>…</svg>"}` | 保留 SVG，只替换 `currentColor` |

`vec` 是 `vector_graphics_compiler` 生成的矢量字节的 Base64 表示。三种条目都能离线显示。尺寸、颜色和加载占位见 [ElIcon 用法](https://github.com/luoyi58624/el/blob/HEAD/packages/el_ui/lib/src/widgets/base/icon/README.md)。

### 验证与排错

- **Debug 仍在联网？** Debug 构建只写入服务地址，跳过扫描和下载；运行时读取产物中的 `baseUrl` 并按需加载图标。验证离线效果请使用 Profile / Release，避免用开发机已有的运行时缓存判断。
- **想知道收集了哪些图标？** 在宿主根目录运行下面的命令。直接运行 `dart run` 不经过 Flutter，若在 `pubspec.yaml` 配了镜像，必须把同一个 `base-url=地址` 参数也传给命令。`.temp/` 下的 JSON 和同名 `.d` 仅用于检查，不要覆盖源文件。

  ```powershell
  New-Item -ItemType Directory -Force .temp | Out-Null
  $mirror = @() # 如使用镜像，改为 @('base-url=https://icons.example.com/v1') 并换成实际地址
  dart run el_gen:icons --output=.temp/el_icons.json @mirror
  (Get-Content -Raw .temp/el_icons.json | ConvertFrom-Json).PSObject.Properties.Name
  ```

- **CI 构建失败？** 首次构建需要访问 Iconify，离线环境可恢复 `.dart_tool/el_gen/icons/` 缓存。已收集的图标下载或编译失败会报出名称和 URL，并中止构建。需要刷新上游图标时，删除对应的 SVG 缓存后重新执行转换。
- **动态名称没有打包？** 需要首屏离线可用的图标，在宿主 `lib/` 中用常量声明。没有配置转换器或包内没有对应条目时，有效名称仍能[按需加载并缓存](https://github.com/luoyi58624/el/blob/HEAD/packages/el_ui/lib/src/widgets/base/icon/README.md#联网与缓存)。

## Dart 代码生成

在使用注解的包的 `pubspec.yaml` 中添加以下依赖。版本与本工作区一致。纯 Dart 包可直接使用模型和源码生成；局部主题示例还需要 Flutter 和 `el_ui`。

```yaml
dependencies:
  el_annotation: ^0.0.1

dev_dependencies:
  build_runner: ^2.15.0
  el_gen: ^0.0.9
```

1. 解析依赖。本仓库在工作区根目录执行 `flutter pub get`。
2. 主库导入 `package:el_annotation/el_annotation.dart`，声明 `part '文件名.g.dart';`。如果注解类写在 `part` 文件中，在所属主库声明生成的 `part`。
3. 进入使用包执行 `dart run build_runner build`。三个生成器各写入缓存中的 `.g.part`，由 `source_gen:combining_builder` 合并成同库的 `.g.dart`。修改注解或生成器后重新生成，不要手改产物。

[默认配置](build.yaml)会自动应用三个生成器。若只需部分功能，可在使用包的 `build.yaml` 限定输入。例如 [el_ui](https://github.com/luoyi58624/el/blob/HEAD/packages/el_ui/build.yaml) 只给 `lib/src/` 下的库生成模型和主题：

```yaml
targets:
  $default:
    builders:
      el_gen:model:
        generate_for: [lib/src/**]
      el_gen:theme:
        generate_for: [lib/src/**]
      el_gen:source_generator:
        enabled: false
```

## 模型生成

模型使用非抽象、非泛型类，通过无名构造函数的命名参数声明重建时需要的字段。混入 `_$类名` 后，调用方只需导入模型，无需导出生成符号。

| 注解 | 默认生成 |
| --- | --- |
| `@ElModelGenerator.copy()` | `copyWith`、`merge`、`==` 和 `hashCode` |
| `@ElModelGenerator.json()` | JSON 读写辅助方法、`==` 和 `hashCode` |
| `@ElModelGenerator.all()` | 以上全部 |
| `@ElModelGenerator(generateEquality: true)` | 仅 `==` 和 `hashCode` |

例如 `lib/src/profile.dart`：

```dart
import 'package:el_annotation/el_annotation.dart';

part 'profile.g.dart';

@ElModelGenerator.all()
class Profile with _$Profile implements ElSerializeModel<Profile> {
  const Profile({this.name});

  final String? name;

  static final Profile defaultModel = _$Profile.defaultModel;
  factory Profile.fromJson(Map<String, dynamic>? json) => _$Profile.fromJson(json);

  @override
  Profile fromJson(Map<String, dynamic>? json) => _$Profile.fromJson(json);

  @override
  Map<String, dynamic> toJson() => _toJsonProfile();
}
```

### 复制与合并

```dart
const profile = Profile(name: 'Lin');
profile.copyWith().name;               // 'Lin'：省略字段
profile.copyWith(name: null).name;     // null：显式清空
profile.merge(const Profile()).name;   // 'Lin'：另一侧没有声明 name
```

`copyWith` 始终整字段替换。默认使用 `$absent` 区分省略和显式 `null`：省略保留原值，`null` 清空可空字段，非空字段拒绝 `null`。指定 `useAbsent: false` 可保留字段参数类型，此时 `null` 表示沿用原值。

开启 `merge` 会自动实现 `ElMergeModel<T>`，其中 `T` 是继承链中最先开启合并的模型类型。若使用 `show` 导入，需要包含 `ElMergeModel`。

`merge` 将对方的 `null` 视为未声明。对象或 Map 字段只有标记 `@ElFieldGenerator(useMerge: true)` 才递归合并。对于 `Map<K, Object>`，同一键的两个值属于相同具体类型且实现了 `ElMergeModel` 时，调用原值的 `merge`，否则取新值。List、Set 始终整体替换。

### 相等性

`generateEquality` 直接生成 `==` 和 `hashCode`，替代旧 `generateProps`，不需要 Equatable 或 props 转发。

相等判断要求相同的运行时类型。普通字段使用自身 `==`，List 按顺序比较，Set、Map 按无序内容比较，嵌套集合递归比较并生成配套哈希。继承时复用父类相等性，并比较中间层及子类新增字段；父类私有字段由所属库处理。比较依据来自模型构造字段，不缓存集合哈希。

键和值都不可空的 Map 字段可通过 `@ElFieldGenerator(equality: ElFieldEquality.typedMap)` 启用浅比较。键使用标准 Map 查找规则，值按 `identical(a, b) || (a.runtimeType == b.runtimeType && a == b)` 比较。哈希由键、值类型和值按键值对无序组合。此选项与 `useMerge` 相互独立。

`ElEvent` 等有特殊比较规则的模型保留手写实现，并设置 `generateEquality: false`。开启生成时如果模型仍有手写 `==` 或 `hashCode`，会在生成阶段明确报错。

### JSON 与继承

使用 `.all()` 或 `.json()` 时，像上面的 `Profile` 一样将公开的 JSON 入口转发到私有 mixin。`defaultModel` 用于跨库嵌套解码，`_toJson类名()` 带模型名，避免子类覆盖影响父类逻辑。

```dart
final profile = Profile.fromJson({'name': 'Lin'});
final json = profile.toJson(); // {'name': 'Lin'}
```

继承模型的每一层都应混入自己的生成 mixin，并通过构造函数接收父类复制参数。这样通过父类引用调用 `copyWith` 或 `merge` 时，仍可保留实际子类和继承字段。未接入生成的子类只继承父类实现。

旧 `.instance()`、`instanceMethods`、`fromJsonDiff` 和构建选项 `ext_suffix` 已移除。更多示例见[模型测试夹具](test/fixtures/models/)。

## 源码提取

`@ElSourceGenerator` 适合同时展示示例和源码，无需另外维护一份字符串。例如在 `lib/sample.dart` 中声明：

```dart
import 'package:el_annotation/el_annotation.dart' show ElSourceGenerator;

part 'sample.g.dart';

@ElSourceGenerator('sampleCode')
class Sample {
  String greet(String name) => 'Hello, $name';
}
```

生成后读取 `sampleCode` 即可得到从 `class Sample` 到右花括号的原始声明，保留类内的格式和 `$name`，不包含类前的注释和注解，也不会执行示例。
getter 名必须是合法且在同一库中唯一的 Dart 标识符。支持 [主库和 part](test/fixtures/source_generator/source.dart)；如果限制了 `generate_for`，应匹配主库，并确保没有像上面的 `el_ui` 配置那样禁用 `el_gen:source_generator`。

## 局部主题生成

`@ElThemeGenerator()` 为以 `ThemeData` 结尾的数据类生成对应的 Theme 组件，
例如 `MenuThemeData` 生成 `MenuTheme`，不要求 `El` 前缀。
主题通过 `InheritedTheme` 传递，支持嵌套合并与 Overlay 捕获。数据类统一声明
本类型的 `static const defaultTheme`；`MenuTheme.of(context)` 未注入时返回它，
`MenuTheme.maybeOf(context)` 未注入时返回 `null`。最外层将声明合并到默认主题，
内层继续合并祖先主题；明暗外观使用 ElStyle 变体。

```dart
import 'package:el_annotation/el_annotation.dart'
    show $absent, ElMergeModel, ElModelGenerator, ElFieldGenerator, ElThemeGenerator;
import 'package:el_ui/views.dart' show ElStyle;
import 'package:flutter/widgets.dart';

part 'menu_theme.g.dart';

@ElModelGenerator.copy()
@ElThemeGenerator()
class MenuThemeData with _$MenuThemeData {
  const MenuThemeData({this.style});

  static const defaultTheme = MenuThemeData();

  @ElFieldGenerator(useMerge: true)
  final ElStyle? style;
}
```

ThemeData 只声明数据，复制、合并和相等性复用模型生成器；已有手写 `merge`
也可以单独使用 `@ElThemeGenerator()`。字段的递归合并须显式标记
`@ElFieldGenerator(useMerge: true)`，`copyWith` 仍整字段替换。

生成后用 `MenuTheme(data: ..., child: ...)` 包裹子树，在子树中通过 `MenuTheme.of(context).style` 读取合并后的样式。主库须导入 Flutter widgets，供生成的 `StatelessWidget` 和 `InheritedTheme` 使用。
