import 'dart:io';

void main() {
  stdout.write('Enter integers separated by space: ');
  String input = stdin.readLineSync() ?? '';
  List<String> parts = input.split(' ');
  List<int> integers = [];

  for (String part in parts) {
    if (part.isEmpty) continue;
    try {
      integers.add(int.parse(part));
    } catch (e) {
      print('Warning: "$part" is not a valid integer. Skipping.');
    }
  }

  print('Final list of integers: $integers');
}
