import 'dart:io';

void main() {
  print("Enter your age:");
  int age = int.parse(stdin.readLineSync()!);

  String Groups;

  if (age >= 0 && age <= 13) {
    Groups = "Child";
  } else if (age >= 14 && age <= 19) {
    Groups = "Teenager";
  } else if (age >= 20 && age <= 59) {
    Groups = "Adult";
  } else if (age >= 60) {
    Groups = "Senior";
  } else {
    Groups = "Invalid";
  }

 
  switch (Groups) {
    case "Child":
      print("You are a Child.");
      break;
    case "Teenager":
      print("You are a Teenager.");
      break;
    case "Adult":
      print("You are an Adult.");
      break;
    case "Senior":
      print("You are a Senior.");
      break;
    default:
      print("Invalid age entered.");
  }
}
