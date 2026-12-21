# el_annotation

为 El 模型、主题和源码生成提供注解、序列化接口及生成代码所需的运行时支持。
只依赖 `collection` 和 `meta`，不依赖 Flutter 或构建工具。

```dart
import 'package:el_annotation/el_annotation.dart';

@ElModelGenerator.json()
class Profile {
  const Profile({this.name});

  final String? name;
}
```

以上只展示注解声明。生成代码请使用 `el_gen ^0.0.9` 和 `build_runner` 作为开发依赖。

`el_gen 0.0.8` 按 `el_dart` 包名识别注解，不能直接替换导入。
同一模型请勿混用两套序列化接口或 `$absent`。
