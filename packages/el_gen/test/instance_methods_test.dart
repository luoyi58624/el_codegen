import 'package:test/test.dart';

import 'fixtures/models/instance_styles.dart'
    show InstanceBase, InstanceLeaf, InstanceMiddle, InstanceSibling, InstanceCaret, InstanceTable;

void main() {
  test('基类引用调用实例操作时保留子类和继承字段', () {
    final calls = <(String, int?)>[];
    final InstanceBase base = InstanceLeaf(depth: 3, onEdit: (text, {count}) => calls.add((text, count)));

    final copy = base.copyWith(label: 'copy') as InstanceLeaf;
    expect(copy.label, 'copy');
    expect(copy.depth, 3);
    copy.onEdit?.call('copied', count: 2);

    final middle = base.merge(const InstanceMiddle(depth: 5, label: 'middle')) as InstanceLeaf;
    expect(middle.label, 'middle');
    expect(middle.depth, 5);
    middle.onEdit?.call('merged');

    final sibling = base.merge(const InstanceSibling(label: 'sibling', color: 'red')) as InstanceLeaf;
    expect(sibling.label, 'sibling');
    expect(sibling.depth, 3);
    expect(sibling.onEdit, same(copy.onEdit));
    expect(base.merge(null), same(base));
    expect(calls, [('copied', 2), ('merged', null)]);
  });

  test('复制始终浅替换，合并只有显式标记的嵌套字段才递归', () {
    const original = InstanceBase(
      label: 'original',
      shallow: InstanceCaret(width: 2, color: 'red'),
      deep: InstanceCaret(width: 2, color: 'red'),
    );
    const incoming = InstanceCaret(color: 'blue');

    final copy = original.copyWith(label: null, deep: incoming);
    expect(copy.label, 'original');
    expect(copy.shallow, same(original.shallow));
    expect(copy.deep, same(incoming));

    final merged = original.merge(const InstanceBase(shallow: incoming, deep: incoming));
    expect(merged.shallow, same(incoming));
    expect(merged.deep!.width, 2);
    expect(merged.deep!.color, 'blue');
  });

  test('三态复制保留原始表格字段、接受整数尺寸并拒绝清空非空字段', () {
    const initial = InstanceTable(maxHeight: 6, cell: InstanceCaret(width: 2));
    const cell = InstanceCaret(color: 'blue');

    final copy = initial.copyWith(height: 24, maxHeight: null, cell: cell);
    expect(copy.height, 24.0);
    expect(copy.maxHeight, isNull);
    expect(copy.cell, same(cell));
    expect(copy.headerCell, same(cell));

    final explicit = copy.copyWith(headerCell: const InstanceCaret(width: 5));
    expect(explicit.copyWith(cell: const InstanceCaret()).headerCell.width, 5);
    expect(explicit.copyWith(headerCell: null).headerCell, same(cell));
    expect(() => explicit.copyWith(height: null), throwsA(isA<TypeError>()));
    expect(() => explicit.copyWith(cell: null), throwsA(isA<TypeError>()));
  });
}
