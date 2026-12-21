import 'package:el_annotation/el_annotation.dart';
import 'package:test/test.dart';

void main() {
  test('默认入口同时提供源码注解和序列化契约', () {
    const annotation = ElSourceGenerator('_code');
    expect(annotation.name, '_code');
    expect(const ElDurationSerialize(), isA<ElSerialize<Duration>>());
  });
}
