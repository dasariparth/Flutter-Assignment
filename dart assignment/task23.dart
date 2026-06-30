import 'dart:io';

double getNumberInput(String prompt) {
  while (true) {
    stdout.write(prompt);
    String input = stdin.readLineSync() ?? '';
    try {
      return double.parse(input);
    } catch (e) {
      print('Invalid input! Please enter a valid number.');
    }
  }
}

void main() {
  double num1 = getNumberInput('Enter first number: ');
  double num2 = getNumberInput('Enter second number: ');

  stdout.write('Enter operation (+, -, *, /): ');
  String op = stdin.readLineSync() ?? '';

  switch (op) {
    case '+':
      print('Result: ${num1 + num2}');
      break;
    case '-':
      print('Result: ${num1 - num2}');
      break;
    case '*':
      print('Result: ${num1 * num2}');
      break;
    case '/':
      if (num2 != 0) {
        print('Result: ${num1 / num2}');
      } else {
        print('Error: Division by zero');
      }
      break;
    default:
      print('Invalid operation.');
  }
}
