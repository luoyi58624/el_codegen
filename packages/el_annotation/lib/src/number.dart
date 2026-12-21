/// 生成代码和内置序列化器共用的数值边界；不从注解入口导出。
abstract final class JsonNumber {
  /// 整数文本必须在有符号 64 位范围内，并且能被当前平台精确表示。
  static T? _checked<T extends num>(String source, T? parsed) {
    if (parsed == null || !parsed.isFinite) return null;
    if (source.length >= 16) {
      final exact = BigInt.tryParse(source);
      if (exact != null && (exact.bitLength > 63 || BigInt.from(parsed) != exact)) return null;
    }
    return parsed;
  }

  static int? parseInt(String source) => _checked(source, int.tryParse(source));

  static num? parse(String source) => _checked(source, num.tryParse(source));
}
