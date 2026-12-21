import 'package:el_annotation/el_annotation.dart';
import 'package:test/test.dart';

void main() {
  group('\$ElGenUtil', () {
    test('递归集合比较和哈希配套，有序与无序规则一致', () {
      final first = {
        'a': [1, null],
        'b': {2, 3},
      };
      final second = {
        'b': {3.0, 2.0},
        'a': [1.0, null],
      };
      expect($ElGenUtil.valueEquals(first, second), isTrue);
      expect($ElGenUtil.valueHash(first), $ElGenUtil.valueHash(second));
      expect($ElGenUtil.valueEquals([1, 2], [2, 1]), isFalse);
      expect($ElGenUtil.valueEquals(null, []), isFalse);
    });

    test('Map 合并保留空表短路的引用，并且不修改输入', () {
      final base = {'a': 1, 'b': 2};
      final other = {'b': 9, 'c': 3};
      expect($ElGenUtil.mergeMaps(base, other), {'a': 1, 'b': 9, 'c': 3});
      expect(base, {'a': 1, 'b': 2});
      expect(other, {'b': 9, 'c': 3});
      expect(identical($ElGenUtil.mergeMaps(base, <String, int>{}), base), isTrue);
      expect(identical($ElGenUtil.mergeMaps(<String, int>{}, other), other), isTrue);
    });

    test('Map 值合并仅对已有非 null 值调用回调', () {
      final base = <String, int?>{'a': 1, 'b': null};
      final other = <String, int?>{'a': 2, 'b': 3, 'c': 4};
      final calls = <(int?, int?)>[];
      int? merge(int? a, int? b) {
        calls.add((a, b));
        return a! + b!;
      }

      expect($ElGenUtil.mergeMapValues(base, other, merge), {'a': 3, 'b': 3, 'c': 4});
      expect(calls, [(1, 2)]);
      expect(base, {'a': 1, 'b': null});
      expect(other, {'a': 2, 'b': 3, 'c': 4});
      expect(identical($ElGenUtil.mergeMapValues(base, <String, int?>{}, merge), base), isTrue);
      expect(identical($ElGenUtil.mergeMapValues(<String, int?>{}, other, merge), other), isTrue);
      expect(calls, [(1, 2)]);
    });

    test('非 Map json 返回 null（不抛异常）', () {
      expect($ElGenUtil.readString('not map', 'a'), null);
      expect($ElGenUtil.readInt('not map', 'a'), null);
      expect($ElGenUtil.readDouble('not map', 'a'), null);
      expect($ElGenUtil.readBool('not map', 'a'), null);
      expect($ElGenUtil.readList('not map', 'a'), null);
      expect($ElGenUtil.readSet('not map', 'a'), null);
      expect($ElGenUtil.readMap('not map', 'a'), null);
    });

    test('key 同时支持驼峰和下划线', () {
      final json = {'user_id': '12'};
      expect($ElGenUtil.readInt(json, 'userId'), 12);
    });

    test('数值解码拒绝非有限数和整数溢出，保留已有的小数截断语义', () {
      for (final value in [double.nan, double.infinity, double.negativeInfinity, 'NaN', 'Infinity', '1e9999']) {
        final json = {'n': value};
        expect($ElGenUtil.readNum(json, 'n'), isNull);
        expect($ElGenUtil.readDouble(json, 'n'), isNull);
        expect($ElGenUtil.readInt(json, 'n'), isNull);
        expect($ElGenUtil.readBool(json, 'n'), isNull);
      }
      expect($ElGenUtil.readInt({'n': '9223372036854775808'}, 'n'), isNull);
      expect($ElGenUtil.readInt({'n': 1e60}, 'n'), isNull);
      expect($ElGenUtil.readInt({'n': ' -2.9 '}, 'n'), -2);
      expect($ElGenUtil.readInt({'n': '1e2'}, 'n'), 100);
    });

    test('JS 不将大整数文本静默转成相邻值', () {
      const id = '9007199254740993';
      expect($ElGenUtil.readInt({'id': id}, 'id'), isNull);
      expect($ElGenUtil.readNum({'id': id}, 'id'), isNull);
      expect(const ElDurationSerialize().deserialize(id), isNull);
    }, testOn: 'js');

    test(r'readNum/readInt/readDouble 支持 num 和带空白字符串', () {
      final json = {'a': 1, 'b': ' 2 ', 'c': ' 1.25 '};
      expect($ElGenUtil.readNum(json, 'a'), 1);
      expect($ElGenUtil.readInt(json, 'b'), 2);
      expect($ElGenUtil.readDouble(json, 'c'), 1.25);
    });

    test(r'readNum/readInt/readDouble fallback 分支覆盖', () {
      final json = {'n': '3', 'i': Object(), 'd': DateTime.fromMillisecondsSinceEpoch(0)};
      expect($ElGenUtil.readNum(json, 'n'), 3);
      expect($ElGenUtil.readInt(json, 'i'), null);
      expect($ElGenUtil.readDouble(json, 'd'), null);
    });

    test(r'readBool 支持 bool/num/0-1 字符串', () {
      final json = {'t': true, 'n1': 1, 'n0': 0, 's1': '1', 's0': '0', 'st': ' true ', 'sf': 'FALSE'};
      expect($ElGenUtil.readBool(json, 't'), true);
      expect($ElGenUtil.readBool(json, 'n1'), true);
      expect($ElGenUtil.readBool(json, 'n0'), false);
      expect($ElGenUtil.readBool(json, 's1'), true);
      expect($ElGenUtil.readBool(json, 's0'), false);
      expect($ElGenUtil.readBool(json, 'st'), true);
      expect($ElGenUtil.readBool(json, 'sf'), false);
    });

    test(r'readList/readSet/readMap 类型不匹配返回 null', () {
      final json = {'l': 'x', 's': 1, 'm': []};
      expect($ElGenUtil.readList<int>(json, 'l'), null);
      expect($ElGenUtil.readSet<int>(json, 's'), null);
      expect($ElGenUtil.readMap<int>(json, 'm'), null);
    });

    test('复杂 json 解析（嵌套/混合类型/驼峰下划线）', () {
      final json = <String, dynamic>{
        'user_id': '12',
        'userName': 'Alice',
        'age': ' 18 ',
        'height': 1.65,
        'is_vip': '1',
        'score': ' 99.5 ',
        'tags': ['a', 'b', 'c'],
        'nums': ['1', 2, 3.1, 'x'],
        'prefs': {'dark_mode': true, 'lang': 'zh'},
        'items': [
          {'item_id': '1', 'price': ' 9.9 '},
          {'itemId': 2, 'price': 10},
          {'item_id': 'x', 'price': 'bad'},
        ],
        'misc': null,
      };

      expect($ElGenUtil.readInt(json, 'userId'), 12);
      expect($ElGenUtil.readString(json, 'userName'), 'Alice');
      expect($ElGenUtil.readInt(json, 'age'), 18);
      expect($ElGenUtil.readDouble(json, 'height'), 1.65);
      expect($ElGenUtil.readBool(json, 'isVip'), true);
      expect($ElGenUtil.readDouble(json, 'score'), 99.5);

      expect($ElGenUtil.readList<String>(json, 'tags'), ['a', 'b', 'c']);
      expect($ElGenUtil.readSet<String>(json, 'tags'), {'a', 'b', 'c'});

      final prefs = $ElGenUtil.readMap<dynamic>(json, 'prefs');
      expect(prefs?['dark_mode'], true);
      expect(prefs?['lang'], 'zh');

      final items = $ElGenUtil.readList<Map<String, dynamic>>(json, 'items');
      expect(items?.length, 3);

      expect($ElGenUtil.readInt(items?[0], 'itemId'), 1);
      expect($ElGenUtil.readDouble(items?[0], 'price'), 9.9);

      expect($ElGenUtil.readInt(items?[1], 'itemId'), 2);
      expect($ElGenUtil.readDouble(items?[1], 'price'), 10.0);

      expect($ElGenUtil.readInt(items?[2], 'itemId'), null);
      expect($ElGenUtil.readDouble(items?[2], 'price'), null);

      // 缺失/空字段返回 null
      expect($ElGenUtil.readString(json, 'notExist'), null);
      expect($ElGenUtil.readString(json, 'misc'), null);
    });

    test(r'readList/readSet/readMap 支持 ElSerializeModel 元素反序列化', () {
      final json = <String, dynamic>{
        'items': [
          {'id': '1'},
          {'id': 2},
        ],
        'itemSet': [
          {'id': '3'},
          {'id': 4},
        ],
        'itemMap': {
          'a': {'id': '5'},
          'b': {'id': 6},
        },
      };

      const fallback = _JsonItem(0);

      expect($ElGenUtil.readList<_JsonItem>(json, 'items', fallback), [_JsonItem(1), _JsonItem(2)]);
      expect($ElGenUtil.readSet<_JsonItem>(json, 'itemSet', fallback), {_JsonItem(3), _JsonItem(4)});
      expect($ElGenUtil.readMap<_JsonItem>(json, 'itemMap', fallback), {'a': _JsonItem(5), 'b': _JsonItem(6)});
    });

    test(r'readMap 支持 raw ElSerializeModel 元素反序列化', () {
      final json = <String, dynamic>{
        'itemMap': {
          'a': {'id': '1'},
          'b': {'id': 2},
        },
      };

      expect($ElGenUtil.readMap<_RawJsonItem>(json, 'itemMap', const _RawJsonItem(0)), {
        'a': _RawJsonItem(1),
        'b': _RawJsonItem(2),
      });
    });

    test('集合比较一边为 null 时返回 false', () {
      expect($ElGenUtil.listEquals(null, [1]), false);
      expect($ElGenUtil.listEquals([1], null), false);
      expect($ElGenUtil.setEquals(null, {1}), false);
      expect($ElGenUtil.setEquals({1}, null), false);
      expect($ElGenUtil.mapEquals(null, {'a': 1}), false);
      expect($ElGenUtil.mapEquals({'a': 1}, null), false);
    });
  });
}

/// 用于验证 `$ElGenUtil` 对模型集合的递归反序列化。
final class _JsonItem implements ElSerializeModel<_JsonItem> {
  /// 创建测试模型。
  const _JsonItem(this.id);

  /// 模型标识。
  final int id;

  @override
  _JsonItem fromJson(Map<String, dynamic>? json) => _JsonItem($ElGenUtil.readInt(json, 'id') ?? id);

  @override
  Map<String, dynamic> toJson() => {'id': id};

  @override
  bool operator ==(Object other) => other is _JsonItem && other.id == id;

  @override
  int get hashCode => id.hashCode;
}

/// 用于验证 raw `ElSerializeModel` 实现也能被识别。
final class _RawJsonItem implements ElSerializeModel {
  /// 创建测试模型。
  const _RawJsonItem(this.id);

  /// 模型标识。
  final int id;

  @override
  _RawJsonItem fromJson(Map<String, dynamic>? json) => _RawJsonItem($ElGenUtil.readInt(json, 'id') ?? id);

  @override
  Map<String, dynamic> toJson() => {'id': id};

  @override
  bool operator ==(Object other) => other is _RawJsonItem && other.id == id;

  @override
  int get hashCode => id.hashCode;
}
