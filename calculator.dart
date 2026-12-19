// Calculator
import 'dart:io';

double readDouble(String prompt) {
  while (true) {
    print(prompt);
    final input = stdin.readLineSync();
    if (input == null) exit(0);
    final value = double.tryParse(input.trim());
    if (value != null) return value;
    print('Invalid number, try again.');
  }
}

void main() {
  // ادخال الرقم الأول
  double number1 = readDouble('Enter your first number:');

  // ادخال رمز العملية
  print('Enter operator (+, -, *, /):');
  String operator = (stdin.readLineSync() ?? '').trim();

  // ادخال الرقم التاني
  double number2 = readDouble('Enter your second number:');

  // القيام بالعملية الحسابية
  switch (operator) {
    case '+':
      print(number1 + number2);
      break;
    case '-':
    case '_': // لو المستخدم كتب _ بدل -
      print(number1 - number2);
      break;
    case '*':
      print(number1 * number2);
      break;
    case '/':
      if (number2 == 0) {
        print('Error: cannot divide by zero.');
      } else {
        print(number1 / number2);
      }
      break;
    default:
      print('Invalid operator');
  }
}
