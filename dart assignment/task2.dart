import 'dart:io';

double celsiusToFahrenheit(double celsius) => (celsius * 9 / 5) + 32;
double fahrenheitToCelsius(double fahrenheit) => (fahrenheit - 32) * 5 / 9;

void main() {
  print('1. Celsius to Fahrenheit');
  print('2. Fahrenheit to Celsius');
  stdout.write('Choose conversion type (1/2): ');
  String? choice = stdin.readLineSync();

  if (choice == '1') {
    stdout.write('Enter temperature in Celsius: ');
    double celsius = double.parse(stdin.readLineSync()!);
    print('${celsius}°C is ${celsiusToFahrenheit(celsius).toStringAsFixed(2)}°F');
  } else if (choice == '2') {
    stdout.write('Enter temperature in Fahrenheit: ');
    double fahrenheit = double.parse(stdin.readLineSync()!);
    print('${fahrenheit}°F is ${fahrenheitToCelsius(fahrenheit).toStringAsFixed(2)}°C');
  } else {
    print('Invalid choice.');
  }
}
