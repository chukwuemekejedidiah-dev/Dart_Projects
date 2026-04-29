import 'dart:io';
void main() {
  stdout.write("Enter student name: ");
  String name = stdin.readLineSync()!;
  List<String> subjects = [
    "Maths", "English","Chemistry", "Futher Maths", "Civic", "Data Processing", "Economics", "Physics", "Computer Science"
  ];
  List<double> scores = [];
  for(String subject in subjects) {
    stdout.write("Enter score for ${subject}: ");
    String score = (stdin.readLineSync()!);
    double grades = double.parse(score);
    scores.add(grades);
  }
  double total = 0;
  for (double s in scores){
    total += s;
  }
  double average = total / scores.length;
  String grade;
  if (average >= 70) {
    grade = "A";
  } else if (average >= 60) {
    grade = "B";
  } else if (average >= 50) {
    grade = "C";
  } else if (average >= 45) {
    grade = "D";
  } else {
    grade = "F";
  }
  int passed = 0;
  for (double s in scores) {
    if (s >= 50) {
      passed++;
    }
  }
  List<String> passedSubjects = [];
  List<String> failedSubjects = [];
  for (int i = 0; i < subjects.length; i++) {
    if (scores[i] >= 50) {
      passedSubjects.add(subjects[i]);
    } else {
      failedSubjects.add(subjects[i]);
    }
  }
  print("\nStudent Report");
  print("Name: $name");
  print("Total: $total");
  print("Average: $average");
  print("Grade: $grade");
  if (failedSubjects.length > 2) {
    print("Repeat class. Failed subjects: ${failedSubjects.join(', ')}");
  } else {
    print("Promoted");
  }
}
