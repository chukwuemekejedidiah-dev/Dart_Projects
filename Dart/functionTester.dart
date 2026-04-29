
import 'package:test/test.dart';


int add(int a, int b) => a + b;
int multiply(int x, int y) => x * y;

void main() {

  group('Math functions', () {
    test('add should return sum of two numbers', () {
      expect(add(2, 3), equals(5));
    });

    test('multiply should return product of two numbers', () {
      expect(multiply(4, 5), equals(20));
    }
);

    test('add with negative numbers', () {
      expect(add(-2, -3), equals(-5));
    });
  });
}
