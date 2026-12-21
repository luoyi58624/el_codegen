import 'dart:io';

import 'package:el_gen/src/icon/transformer.dart';

/// Flutter 将 pubspec.yaml 中的 transformers.args 作为命令行参数传入。
Future<void> main(List<String> arguments) =>
    IconTransformer.run(arguments, debug: Platform.environment['FLUTTER_BUILD_MODE'] == 'debug');
