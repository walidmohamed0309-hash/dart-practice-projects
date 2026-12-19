// To-Do list
import 'dart:io';

String readLine(String prompt) {
  print(prompt);
  final input = stdin.readLineSync();
  if (input == null) exit(0);
  return input.trim();
}

void showTasks(List<String> tasks) {
  for (int i = 0; i < tasks.length; i++) {
    print('${i + 1}. ${tasks[i]}');
  }
}

void main() {
  List<String> tasks = [];

  while (true) {
    print('\n==== To-Do List ====');
    print('1: Add task');
    print('2: Show tasks');
    print('3: Delete task');
    print('4: Exit');

    String choice = readLine('Choice:');

    if (choice == '1') {
      String task = readLine('Enter task:');
      if (task.isEmpty) {
        print('Task cannot be empty.');
      } else {
        tasks.add(task);
        print('Task added!');
      }
    } else if (choice == '2') {
      if (tasks.isEmpty) {
        print('No tasks yet.');
      } else {
        showTasks(tasks);
      }
    } else if (choice == '3') {
      if (tasks.isEmpty) {
        print('Task list is empty.');
      } else {
        showTasks(tasks);
        int? index = int.tryParse(readLine('Enter task number to delete:'));
        if (index == null || index < 1 || index > tasks.length) {
          print('Invalid task number.');
        } else {
          tasks.removeAt(index - 1);
          print('Task deleted!');
        }
      }
    } else if (choice == '4') {
      print('Goodbye!');
      break;
    } else {
      print('Invalid choice.');
    }
  }
}
