// Student Management System
import 'dart:io';

String readLine(String prompt) {
  print(prompt);
  final input = stdin.readLineSync();
  if (input == null) exit(0);
  return input.trim();
}

class Student {
  final int id;
  final String name;
  final String department;
  double _grade;

  Student({
    required this.id,
    required this.name,
    required this.department,
    required double grade,
  }) : _grade = grade;

  double get grade => _grade;

  set grade(double value) {
    if (value < 0 || value > 100) {
      throw ArgumentError('Grade must be between 0 and 100');
    }
    _grade = value;
  }

  String get status => _grade >= 50 ? 'Passed' : 'Failed';

  void showInfo() {
    print('''
-------------------------
ID: $id
Name: $name
Department: $department
Grade: $grade
Status: $status
-------------------------''');
  }
}

class StudentSystem {
  final List<Student> _students = [];

  Student? findById(int id) {
    for (final student in _students) {
      if (student.id == id) return student;
    }
    return null;
  }

  void addStudent() {
    int? id = int.tryParse(readLine('\nEnter student ID:'));
    if (id == null) {
      print('Invalid ID.');
      return;
    }

    if (findById(id) != null) {
      print('This ID already exists.');
      return;
    }

    String name = readLine('Enter student name:');
    if (name.isEmpty) {
      print('Name cannot be empty.');
      return;
    }

    String department = readLine('Enter department:');
    if (department.isEmpty) {
      print('Department cannot be empty.');
      return;
    }

    double? grade = double.tryParse(readLine('Enter grade (0 - 100):'));
    if (grade == null || grade < 0 || grade > 100) {
      print('Invalid grade.');
      return;
    }

    _students.add(
      Student(id: id, name: name, department: department, grade: grade),
    );
    print('Student added successfully.');
  }

  void showStudents() {
    if (_students.isEmpty) {
      print('\nNo students found.');
      return;
    }

    print('\n===== Student List =====');
    for (final student in _students) {
      student.showInfo();
    }
  }

  void searchStudent() {
    int? id = int.tryParse(readLine('\nEnter student ID:'));
    if (id == null) {
      print('Invalid ID.');
      return;
    }

    Student? student = findById(id);
    if (student == null) {
      print('Student not found.');
    } else {
      student.showInfo();
    }
  }

  void updateGrade() {
    int? id = int.tryParse(readLine('\nEnter student ID:'));
    if (id == null) {
      print('Invalid ID.');
      return;
    }

    Student? student = findById(id);
    if (student == null) {
      print('Student not found.');
      return;
    }

    print('Current grade: ${student.grade}');
    double? newGrade = double.tryParse(readLine('Enter new grade:'));
    if (newGrade == null || newGrade < 0 || newGrade > 100) {
      print('Invalid grade.');
      return;
    }

    student.grade = newGrade;
    print('Grade updated successfully.');
  }

  void deleteStudent() {
    int? id = int.tryParse(readLine('\nEnter student ID:'));
    if (id == null) {
      print('Invalid ID.');
      return;
    }

    Student? student = findById(id);
    if (student == null) {
      print('Student not found.');
      return;
    }

    _students.remove(student);
    print('Student deleted successfully.');
  }
}

void main() {
  final system = StudentSystem();
  bool running = true;

  while (running) {
    print('''

===== Student Management System =====
1. Add Student
2. Show All Students
3. Search Student
4. Update Student Grade
5. Delete Student
6. Exit''');

    switch (readLine('Choose an option:')) {
      case '1':
        system.addStudent();
        break;
      case '2':
        system.showStudents();
        break;
      case '3':
        system.searchStudent();
        break;
      case '4':
        system.updateGrade();
        break;
      case '5':
        system.deleteStudent();
        break;
      case '6':
        running = false;
        print('Application closed.');
        break;
      default:
        print('Invalid option.');
    }
  }
}
