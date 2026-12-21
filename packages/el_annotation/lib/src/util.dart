import 'package:collection/collection.dart' show DeepCollectionEquality, ListEquality, MapEquality, SetEquality;

import 'serialize.dart' show ElSerialize, ElSerializeModel;

/// fromJson 类型转换错误的统一前缀。
const String _fromJsonErrorStart = '(error) ElModelGenerator fromJson: ';

/// fromJson 类型转换错误的统一后缀。
const String _fromJsonErrorEnd = '提示：此错误仅在开发环境下显示。';

/// 为 el_gen 生成的代码提供字段读取、集合比较与合并支持。
///
/// 此类由生成代码使用，业务代码无需直接调用。
/// 字段读取方法末尾的可选参数 `underlineKey` 由生成器在编译期计算；
/// 省略时会在运行时将驼峰 key 转成下划线 key。
class $ElGenUtil {
  /// List、Iterable 有序比较，Set 和 Map 无序比较，嵌套集合递归处理。
  static bool valueEquals(Object? first, Object? second) => _valueEquality.equals(first, second);

  /// 与 [valueEquals] 配套，不缓存哈希，集合变化后重新计算。
  static int valueHash(Object? value) => _valueEquality.hash(value);

  static const _valueEquality = DeepCollectionEquality();

  /// 类型也是异构表值的一部分，null 表示缺失的键。
  static bool typedValueEquals(Object? a, Object? b) => identical(a, b) || (a.runtimeType == b.runtimeType && a == b);

  /// 使用普通 Map 的键语义，集合值按自身的相等规则比较。
  static bool typedMapEquals(Map<Object, Object>? a, Map<Object, Object>? b) {
    if (identical(a, b)) return true;
    if (a == null || b == null || a.length != b.length) return false;
    for (final entry in a.entries) {
      if (!typedValueEquals(entry.value, b[entry.key])) return false;
    }
    return true;
  }

  /// 与 [typedMapEquals] 配套，插入顺序不影响哈希。
  static int typedMapHash(Map<Object, Object>? map) => map == null
      ? null.hashCode
      : Object.hashAllUnordered(map.entries.map((e) => Object.hash(e.key, e.value.runtimeType, e.value)));

  /// 禁止实例化工具类。
  $ElGenUtil._(); // coverage:ignore-line

  // 与生成器的下划线键规则保持一致，只有未预计算键名时才需要转换。
  static final _wordBoundary = RegExp('(?<=[a-z])[A-Z]');

  /// 生成器与运行时使用同一套 JSON 字段名转换规则。
  static String toUnderline(String key) => key.replaceAllMapped(_wordBoundary, (m) => '_${m[0]}').toLowerCase();

  /// json key 需要同时支持驼峰、下划线。
  static dynamic _getJsonValue(dynamic json, String key, [String? underlineKey]) {
    if (json is! Map) return null;
    final value = json[key];
    if (value != null) return value;
    final key2 = underlineKey ?? toUnderline(key);
    return key2 == key ? null : json[key2];
  }

  /// 读取字符串字段。只对具有无歧义字符串表示的标量（num/bool/BigInt）做隐式转换，
  /// Map、List 等复合类型静默 toString 只会把脏数据变成更难排查的脏字符串，一律返回 null。
  static String? readString(dynamic json, String key, [String? underlineKey]) {
    final value = _getJsonValue(json, key, underlineKey);
    if (value == null) return null;
    if (value is String) return value;
    if (value is num || value is bool || value is BigInt) {
      return value.toString();
    }
    return null;
  }

  /// 读取 num 字段，支持 num 与可解析字符串。
  static num? readNum(dynamic json, String key, [String? underlineKey]) {
    final value = _getJsonValue(json, key, underlineKey);
    if (value == null) return null;
    if (value is num) return value;
    return num.tryParse(value.toString());
  }

  /// 读取 int 字段，支持 num 与可解析字符串。
  static int? readInt(dynamic json, String key, [String? underlineKey]) {
    final value = _getJsonValue(json, key, underlineKey);
    if (value == null) return null;
    if (value is int) return value;
    if (value is num) return value.toInt();
    if (value is String) {
      final v = num.tryParse(value.trim());
      return v?.toInt();
    }
    return int.tryParse(value.toString().trim());
  }

  /// 读取 double 字段，支持 num 与可解析字符串。
  static double? readDouble(dynamic json, String key, [String? underlineKey]) {
    final value = _getJsonValue(json, key, underlineKey);
    if (value == null) return null;
    if (value is double) return value;
    if (value is num) return value.toDouble();
    if (value is String) return double.tryParse(value.trim());
    return double.tryParse(value.toString().trim());
  }

  /// 读取 bool 字段，支持 bool、num、`0/1` 与 bool 字符串。
  static bool? readBool(dynamic json, String key, [String? underlineKey]) {
    final value = _getJsonValue(json, key, underlineKey);
    if (value == null) return null;
    if (value is bool) return value;
    if (value is num) return value != 0;
    final s = value.toString().trim().toLowerCase();
    if (s == '1') return true;
    if (s == '0') return false;
    return bool.tryParse(s);
  }

  /// 读取 List 字段；传入 [model] 时，将每个 Map 元素递归反序列化成模型。
  static List<T>? readList<T>(dynamic json, String key, [T? model, String? underlineKey]) {
    final value = _getJsonValue(json, key, underlineKey);
    if (value is List) {
      try {
        final serializeModel = _asSerializeModel<T>(model);
        if (serializeModel != null) {
          return value.map((item) => _modelFromJson<T>(item, serializeModel)).toList();
        }
        return List<T>.from(value);
      } catch (e) {
        _throwFromJsonError(key, 'List<${T.toString()}>', value);
      }
    }
    return null;
  }

  /// 读取 Set 字段；传入 [model] 时，将每个 Map 元素递归反序列化成模型。
  static Set<T>? readSet<T>(dynamic json, String key, [T? model, String? underlineKey]) {
    final value = _getJsonValue(json, key, underlineKey);
    if (value is Iterable) {
      try {
        final serializeModel = _asSerializeModel<T>(model);
        if (serializeModel != null) {
          return value.map((item) => _modelFromJson<T>(item, serializeModel)).toSet();
        }
        return Set<T>.from(value);
      } catch (e) {
        _throwFromJsonError(key, 'Set<${T.toString()}>', value);
      }
    }
    return null;
  }

  /// 读取 Map 字段；传入 [model] 时，将每个 Map value 递归反序列化成模型。
  static Map<String, T>? readMap<T>(dynamic json, String key, [T? model, String? underlineKey]) {
    final value = _getJsonValue(json, key, underlineKey);
    if (value is Map) {
      try {
        final serializeModel = _asSerializeModel<T>(model);
        if (serializeModel != null) {
          return <String, T>{
            for (final entry in value.entries) entry.key as String: _modelFromJson<T>(entry.value, serializeModel),
          };
        }
        return Map<String, T>.from(value);
      } catch (e) {
        _throwFromJsonError(key, 'Map<String, ${T.toString()}>', value);
      }
    }
    return null;
  }

  /// 读取模型字段，并委托给模型自身的 fromJson。
  static T? readModel<T>(dynamic json, String key, T model, [String? underlineKey]) {
    final value = _getJsonValue(json, key, underlineKey);
    if (value == null) return null;
    final serializeModel = _asSerializeModel<T>(model);
    if (serializeModel == null) return null;
    return _modelFromJson(value, serializeModel);
  }

  /// 读取字段，并委托给指定的序列化器进行反序列化。
  static T? readWithSerializer<T>(dynamic json, String key, ElSerialize<T> serialize, [String? underlineKey]) {
    final value = _getJsonValue(json, key, underlineKey);
    if (value == null) return null;
    return serialize.deserialize(_asSerializeInput(value));
  }

  /// 读取 List 字段，用自定义序列化逐个还原元素（例如 `List<DateTime>`），
  /// 反序列化失败（返回 null 或抛出异常）的元素按目标可空性处理：
  /// 元素非空类型时跳过，可空类型时保留 null。
  static List<T>? readListWithSerializer<T>(dynamic json, String key, ElSerialize serialize, [String? underlineKey]) {
    final value = _getJsonValue(json, key, underlineKey);
    if (value is! List) return null;
    final result = <T>[];
    for (final item in value) {
      final decoded = _decodeCustom(serialize, item);
      if (decoded is T) result.add(decoded);
    }
    return result;
  }

  /// 读取 Set 字段，用自定义序列化逐个还原元素。
  static Set<T>? readSetWithSerializer<T>(dynamic json, String key, ElSerialize serialize, [String? underlineKey]) {
    final value = _getJsonValue(json, key, underlineKey);
    if (value is! Iterable) return null;
    final result = <T>{};
    for (final item in value) {
      final decoded = _decodeCustom(serialize, item);
      if (decoded is T) result.add(decoded);
    }
    return result;
  }

  /// 读取 Map 字段，用自定义序列化逐个还原 value。
  static Map<String, T>? readMapWithSerializer<T>(
    dynamic json,
    String key,
    ElSerialize serialize, [
    String? underlineKey,
  ]) {
    final value = _getJsonValue(json, key, underlineKey);
    if (value is! Map) return null;
    final result = <String, T>{};
    for (final entry in value.entries) {
      final decoded = _decodeCustom(serialize, entry.value);
      if (decoded is T) result[entry.key as String] = decoded;
    }
    return result;
  }

  /// 逐元素调用自定义反序列化，用户手写的序列化器遇到脏数据可能直接抛出，
  /// 单个坏元素不应导致整个集合解析失败。
  static dynamic _decodeCustom(ElSerialize serialize, dynamic item) {
    try {
      return serialize.deserialize(item == null ? null : _asSerializeInput(item));
    } catch (_) {
      return null;
    }
  }

  /// 供生成代码解码嵌套集合，保持字段级错误报告与发布模式的容错行为。
  static T? readWithDecoder<T>(dynamic json, String key, T? Function(dynamic value) decode, [String? underlineKey]) {
    final value = _getJsonValue(json, key, underlineKey);
    if (value == null) return null;
    try {
      return decode(value);
    } catch (_) {
      _throwFromJsonError(key, '$T', value);
      return null;
    }
  }

  /// 供嵌套集合的叶子元素复用自定义序列化的转换与异常处理规则。
  static dynamic deserializeValue(ElSerialize serialize, dynamic value) => _decodeCustom(serialize, value);

  /// 比较两个 List 是否相等，并安全处理 null。
  static bool listEquals(List? value1, List? value2) => const ListEquality().equals(value1, value2);

  /// 比较两个 Set 是否相等，并安全处理 null。
  static bool setEquals(Set? value1, Set? value2) => const SetEquality().equals(value1, value2);

  /// 比较两个 Map 是否相等，并安全处理 null。
  static bool mapEquals(Map? value1, Map? value2) => const MapEquality().equals(value1, value2);

  /// 合并两个 Map，同名 key 使用 [other] 的值。
  ///
  /// 任意一侧为空时直接返回另一侧原实例，保留引用相等性。
  static Map<K, V> mergeMaps<K, V>(Map<K, V> base, Map<K, V> other) {
    if (other.isEmpty) return base;
    if (base.isEmpty) return other;
    return {...base, ...other};
  }

  /// 合并两个 Map，同名 key 的值通过 [merge] 回调合并。
  ///
  /// 任意一侧为空时直接返回另一侧原实例。
  /// [base] 中的 null 值视为缺失，直接取 [other] 的值，不调用 [merge]。
  /// 嵌套值的合并行为由回调决定，此方法不自动递归遍历 Map。
  static Map<K, V> mergeMapValues<K, V>(Map<K, V> base, Map<K, V> other, V Function(V a, V b) merge) {
    if (other.isEmpty) return base;
    if (base.isEmpty) return other;
    final result = Map<K, V>.of(base);
    for (final entry in other.entries) {
      final existing = base[entry.key];
      result[entry.key] = existing == null ? entry.value : merge(existing, entry.value);
    }
    return result;
  }

  /// [ElSerialize.deserialize] 只接受 String，后端把时间戳等值以数字下发是常态，
  /// 这里统一转成字符串交给反序列化，而不是直接类型转换崩溃。
  static String _asSerializeInput(dynamic value) {
    return value is String ? value : value.toString();
  }

  /// 将默认模型收窄成可反序列化接口。
  static ElSerializeModel? _asSerializeModel<T>(T? model) {
    if (model is ElSerializeModel) return model;
    return null;
  }

  /// 将 json Map 转换成模型实例。
  static T _modelFromJson<T>(dynamic value, ElSerializeModel model) {
    final result = switch (value) {
      null => model.fromJson(null),
      Map<String, dynamic>() => model.fromJson(value),
      Map() => model.fromJson(Map<String, dynamic>.from(value)),
      _ => model.fromJson(null),
    };
    return result as T;
  }

  /// 在调试环境抛出更明确的类型转换错误，发布环境保持历史兼容返回 null。
  static void _throwFromJsonError(String key, String target, Object value) {
    if (!const bool.fromEnvironment('dart.vm.product')) {
      throw '$_fromJsonErrorStart: $key -> $target 类型转换失败, '
          'json data: \n'
          '================================================================\n'
          '$value\n'
          '================================================================\n'
          '$_fromJsonErrorEnd';
    }
  }
}
