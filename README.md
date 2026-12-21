# el_codegen

- [el_annotation](packages/el_annotation)：应用依赖，提供注解、序列化接口和生成代码的运行时支持。
- [el_gen](packages/el_gen)：开发依赖，提供模型、主题和源码生成器，以及图标打包工具。

在仓库根目录执行 `dart pub get` 和 `dart analyze`，再分别进入两个包执行 `dart test`。
发布时先发布 el_annotation，再发布依赖它的 el_gen。
