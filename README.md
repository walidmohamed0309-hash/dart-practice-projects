# Dart Practice Projects

A collection of small command-line programs written in [Dart](https://dart.dev) while learning the language.
The projects are ordered from simple to more advanced.

## Projects

| # | File | Description | Concepts practiced |
|---|------|-------------|--------------------|
| 1 | `calculator.dart` | Calculator for two numbers (`+`, `-`, `*`, `/`) | input/output, `switch`, input validation |
| 2 | `number_guessing_game.dart` | Guess a random number between 1 and 100 | `Random`, `while` loop, attempt counter |
| 3 | `grades_average.dart` | Reads 3 grades, prints the average and letter grade (A-F) | lists, `for` loops, `if / else if` |
| 4 | `todo_list.dart` | Add, show and delete tasks from a menu | lists, menu loop, index validation |
| 5 | `expense_tracker.dart` | Track expenses, show the total, delete entries | parallel lists, menu loop |
| 6 | `student_management_system.dart` | Add, search, update, and delete students | classes, getters/setters, encapsulation |

## Requirements

- [Dart SDK](https://dart.dev/get-dart) (version 3.0 or newer recommended)

## How to run

Clone the repository and run any file with:

```bash
dart run calculator.dart
```

Replace `calculator.dart` with any file from the table above.

## Example

Running `calculator.dart`:

```
Enter your first number:
12
Enter operator (+, -, *, /):
*
Enter your second number:
3
36.0
```

## Notes

- All programs use `stdin` for input, so run them in a terminal.
- Inputs are validated with `tryParse`, so invalid input does not crash the programs.

## Author

**Walid Mohamed**, Computer Science student. [GitHub profile](https://github.com/walidmohamed0309-hash)
