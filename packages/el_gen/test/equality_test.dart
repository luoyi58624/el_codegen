import 'dart:typed_data';

import 'package:test/test.dart';

import 'fixtures/models/equality.dart';
import 'fixtures/models/equality_parent.dart';

void main() {
  test('typedMap 仅改变标记字段的相等性和哈希，保留标准键语义', () {
    final token = <int>[];
    final first = EqualityValue(tokens: {1: token, 'x': 1});
    final same = EqualityValue(tokens: {'x': 1, 1.0: token});
    expect(first, same);
    expect(first.hashCode, same.hashCode);
    expect(first, isNot(EqualityValue(tokens: {1: token, 'x': 1.0})));
    expect(first, isNot(EqualityValue(tokens: {1: <int>[], 'x': 1})));
    expect(EqualityValue(), isNot(EqualityValue(tokens: {})));
    expect(EqualityValue(mapping: {'x': 1}), EqualityValue(mapping: {'x': 1.0}));
  });

  test('嵌套集合按内容比较，数值等价时哈希一致', () {
    final first = EqualityValue(
      value: {
        'nested': [
          1,
          {'x': 2},
        ],
      },
      items: [1, null, 2],
      tags: {1, 2.0},
      mapping: {
        'a': [1, 2],
        'b': {3, 4},
      },
    );
    final second = EqualityValue(
      value: {
        'nested': [
          1.0,
          {'x': 2.0},
        ],
      },
      items: [1, null, 2],
      tags: {2, 1.0},
      mapping: {
        'b': {4, 3},
        'a': [1, 2],
      },
    );
    expect(first, second);
    expect(first.hashCode, second.hashCode);
    expect({first, second}, hasLength(1));
    expect({first: 'found'}[second], 'found');
  });

  test('List 顺序有意义，null、空集合和集合种类分别比较', () {
    expect(EqualityValue(items: [1, 2]), isNot(EqualityValue(items: [2, 1])));
    expect(const EqualityValue(), isNot(const EqualityValue(items: [])));
    expect(EqualityValue(value: [1, 2]), isNot(EqualityValue(value: {1, 2})));
  });

  test('回调使用自身相等规则，换闭包后不相等', () {
    void first() {}
    void second() {}
    final value = EqualityValue(callback: first);
    expect(value, EqualityValue(callback: first));
    expect(value.hashCode, EqualityValue(callback: first).hashCode);
    expect(value, isNot(EqualityValue(callback: second)));
  });

  test('集合修改后重新计算相等性，不缓存旧哈希', () {
    final items = [1];
    final value = EqualityValue(items: items);
    expect(value, EqualityValue(items: [1]));
    items.add(2);
    final expected = EqualityValue(items: [1, 2]);
    expect(value, expected);
    expect(value.hashCode, expected.hashCode);
    expect(value, isNot(EqualityValue(items: [1])));
  });

  test('跨库父类私有字段、中间层与子类字段全部参与比较', () {
    const first = EqualityChild(id: 'id', depth: 2, label: 'label');
    const same = EqualityChild(id: 'id', depth: 2, label: 'label');
    expect(first, same);
    expect(first.hashCode, same.hashCode);
    expect(first, isNot(const EqualityChild(id: 'other', depth: 2, label: 'label')));
    expect(first, isNot(const EqualityChild(id: 'id', depth: 3, label: 'label')));
    expect(first, isNot(const EqualityChild(id: 'id', depth: 2, label: 'other')));
    const parent = EqualityParent(id: 'id');
    expect(parent == first, isFalse);
    expect(first == parent, isFalse);
  });

  test('空模型与显式关闭的模型保留各自契约', () {
    expect(EqualityEmpty(), EqualityEmpty());
    expect(EqualityEmpty().hashCode, EqualityEmpty().hashCode);
    final first = EqualityIdentity(value: 1);
    expect(first, same(first));
    expect(first == EqualityIdentity(value: 1), isFalse);
  });

  test('生成子类复用手写父类的比较规则', () {
    const first = EqualityCustomChild(code: 'ab', depth: 2);
    const same = EqualityCustomChild(code: 'cd', depth: 2);
    expect(first, same);
    expect(first.hashCode, same.hashCode);
    expect(first, isNot(const EqualityCustomChild(code: 'abc', depth: 2)));
    expect(first, isNot(const EqualityCustomChild(code: 'ab', depth: 3)));
  });

  test('集合子类型与 Iterable 同样按内容比较', () {
    final first = EqualityValue(bytes: Uint8List.fromList([1, 2]), sequence: Iterable.generate(2));
    final second = EqualityValue(bytes: Uint8List.fromList([1, 2]), sequence: Iterable.generate(2));
    expect(first, second);
    expect(first.hashCode, second.hashCode);
    expect(first, isNot(EqualityValue(bytes: Uint8List.fromList([1, 3]), sequence: Iterable.generate(2))));
  });
}
