import 'dart:io';

void main() {
  stdout.write('Enter your name: ');
  String? name = stdin.readLineSync();

  stdout.write('Enter your age: ');
  int age = int.parse(stdin.readLineSync()!);

  int yearsTo100 = 100 - age;

  print('Welcome $name! You have $yearsTo100 years left until you turn 100.');
}
