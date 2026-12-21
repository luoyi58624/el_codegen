# el_codegen

- [el_annotation](packages/el_annotation)：应用依赖，提供注解、序列化接口和生成代码的运行时支持。
- [el_gen](packages/el_gen)：开发依赖，提供模型和源码生成器，以及图标打包工具。

## 工作区命令

在仓库根目录执行：

```sh
dart pub get
dart run melos run generate  # 重新生成测试样例
dart run melos run check     # 格式、静态分析和测试
dart run melos publish       # 只做发布预检
```

确认版本号、更新日志和预检结果后，执行 `dart run melos publish --no-dry-run`。
首次发布时先用 `--scope=el_annotation` 发布注解包，等 pub.dev 可解析该版本后再用 `--scope=el_gen` 发布生成器。
