import 'dart:io';

void main() {
  try {
    stdout.write('Enter dividend: ');
    int a = int.parse(stdin.readLineSync()!);
    stdout.write('Enter divisor: ');
    int b = int.parse(stdin.readLineSync()!);

    if (b == 0) throw UnsupportedError('Division by zero is not allowed.');

    print('Result: ${a ~/ b}');
  } on UnsupportedError catch (e) {
    print('Error: ${e.message}');
  } catch (e) {
    print('Unexpected error: $e');
  }
}
