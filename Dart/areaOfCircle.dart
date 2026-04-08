import 'dart:io';

void main() {
  const double pi = 3.14159;

  stdout.write('Enter the radius of the circle: ');
  String? input = stdin.readLineSync();

  double? radius = double.tryParse(input ?? '');

  if (radius != null && radius > 0) {
    double area = pi * radius * radius;
    print('The area of the circle with radius $radius is $area');
  } else {
    print('Invalid input. Please enter a positive number.');
  }
}
