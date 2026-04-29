import 'dart:io';

void main() {
  stdout.write('Enter your first number: ');
  String? input1 = stdin.readLineSync();
  int number1 = int.parse(input1!);

  stdout.write('Enter your second number: ');
  String? input2 = stdin.readLineSync();
  int number2 = int.parse(input2!);

  print("The HCF is ${hcf(number1, number2)}");
  print("The LCM is ${lcm(number1, number2)}");
}

int biggestDivisor(int number1, int number2) {
  while (number2 != 0) {
    int remainder = number1 % number2;
    number1 = number2;
    number2 = remainder;
  }
  return number1;
}

int hcf(int number1, int number2) {
  return biggestDivisor(number1, number2);
}

int lcm(int number1, int number2) {
  return (number1 * number2) ~/ biggestDivisor(number1, number2);
}
