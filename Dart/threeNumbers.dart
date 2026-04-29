import 'dart:io';

void main() {
 
  print("Enter the first number:");
  int number1 = int.parse(stdin.readLineSync()!);

  print("Enter the second number:");
  int number2 = int.parse(stdin.readLineSync()!);

  print("Enter the third number:");
  int number3 = int.parse(stdin.readLineSync()!);


  if (number1 == number2 && number1 == number3) {
    print("The three numbers are equal");
  } else if (number1 == number2 && number2 != number3) {
    print("Two of the three numbers are equal");
  } else if (number1 != number2 && number2 == number3) {
    print("Two of the three numbers are equal");
  } else {
    print("None of the three numbers are equal");
  }
}
