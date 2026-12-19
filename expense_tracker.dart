// Expense Tracker
import 'dart:io';

String readLine(String prompt) {
  print(prompt);
  final input = stdin.readLineSync();
  if (input == null) exit(0);
  return input.trim();
}

void showExpenses(List<String> names, List<double> amounts) {
  for (int i = 0; i < names.length; i++) {
    print('${i + 1}. ${names[i]} - ${amounts[i]}');
  }
}

void main() {
  List<String> names = [];
  List<double> amounts = [];

  while (true) {
    print('\n===== EXPENSE TRACKER =====');
    print('1. Add expense');
    print('2. Show expenses');
    print('3. Show total');
    print('4. Delete expense');
    print('5. Exit');

    String choice = readLine('Choice:');

    if (choice == '1') {
      String name = readLine('Enter expense name:');
      if (name.isEmpty) {
        print('Name cannot be empty.');
        continue;
      }

      double? amount = double.tryParse(readLine('Enter amount:'));
      if (amount == null || amount < 0) {
        print('Invalid amount.');
        continue;
      }

      names.add(name);
      amounts.add(amount);
      print('Expense added!');
    } else if (choice == '2') {
      if (names.isEmpty) {
        print('No expenses!');
      } else {
        showExpenses(names, amounts);
      }
    } else if (choice == '3') {
      double total = 0;
      for (double amount in amounts) {
        total += amount;
      }
      print('Total: $total'); // برا اللوب، بيتطبع مرة واحدة
    } else if (choice == '4') {
      if (names.isEmpty) {
        print('No expenses!');
      } else {
        showExpenses(names, amounts);
        int? index = int.tryParse(readLine('Enter number to delete:'));
        if (index == null || index < 1 || index > names.length) {
          print('Invalid number.');
        } else {
          names.removeAt(index - 1);
          amounts.removeAt(index - 1);
          print('Expense deleted!');
        }
      }
    } else if (choice == '5') {
      print('Goodbye!');
      break;
    } else {
      print('Invalid choice.');
    }
  }
}
