// Grades average and letter grade
import 'dart:io';

double readGrade(String prompt) {
  while (true) {
    print(prompt);
    final input = stdin.readLineSync();
    if (input == null) exit(0);
    final value = double.tryParse(input.trim());
    if (value != null && value >= 0 && value <= 100) return value;
    print('Invalid grade, enter a number between 0 and 100.');
  }
}

void main() {
  List<double> grades = []; // ليست فاضية

  for (int i = 0; i < 3; i++) {
    grades.add(readGrade('Enter grade ${i + 1}:'));
  }

  double total = 0;
  for (double grade in grades) {
    total += grade; // total = total + grade
  }

  double average = total / grades.length; // حساب المتوسط

  String result;
  if (average >= 90) {
    result = 'A';
  } else if (average >= 80) {
    result = 'B';
  } else if (average >= 70) {
    result = 'C';
  } else if (average >= 60) {
    result = 'D';
  } else {
    result = 'F';
  }

  print('Grades: $grades');
  print('Total: $total');
  print('Average: ${average.toStringAsFixed(2)}');
  print('Grade: $result');
}
