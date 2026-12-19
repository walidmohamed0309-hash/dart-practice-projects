// Number guessing game
import 'dart:io';
import 'dart:math';

void main() {
  final random = Random();
  final secretNumber = random.nextInt(100) + 1; // من 1 لـ 100
  int attempts = 0;
  int guess = 0;

  while (guess != secretNumber) {
    print('Guess the number (1 - 100):');

    final input = stdin.readLineSync();
    if (input == null) exit(0);

    final parsed = int.tryParse(input.trim());
    if (parsed == null) {
      print('Please enter a valid whole number.');
      continue;
    }

    guess = parsed;
    attempts++;

    if (guess > secretNumber) {
      print('Too high!');
    } else if (guess < secretNumber) {
      print('Too low!');
    } else {
      print('Correct! 🎉 You got it in $attempts attempts.');
    }
  }
}
