import 'dart:io';

int fibonacci(int n) {
  if (n <= 1) return n;
  return fibonacci(n - 1) + fibonacci(n - 2);
}

void main() {
  stdout.write('Enter the max value for Fibonacci series: ');
  int limit = int.parse(stdin.readLineSync()!);

  print('Fibonacci series up to $limit:');
  int i = 0;
  while (true) {
    int val = fibonacci(i);
    if (val > limit) break;
    stdout.write('$val ');
    i++;
  }
  print('');
}
