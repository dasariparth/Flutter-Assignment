import 'dart:io';
import 'dart:math';

void main() {
  const double piValue = pi;

  stdout.write('Enter the radius of the circle: ');
  double radius = double.parse(stdin.readLineSync()!);

  double area = piValue * radius * radius;
  double circumference = 2 * piValue * radius;

  print('Area: ${area.toStringAsFixed(2)}');
  print('Circumference: ${circumference.toStringAsFixed(2)}');
}
