import 'dart:io';

int factorial(int n) {
  if (n == 0 || n == 1) return 1;
  return n * factorial(n - 1);
}

void main() {
  stdout.write('Enter a number: ');
  int? n = int.tryParse(stdin.readLineSync() ?? '');

  if (n != null && n >= 0) {
    print('Factorial of $n is ${factorial(n)}');
  } else {
    print('Invalid input. Please enter a non-negative integer.');
  }
}
