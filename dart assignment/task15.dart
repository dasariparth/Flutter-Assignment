import 'dart:io';

void main() {
  stdout.write('Enter a string: ');
  String input = stdin.readLineSync() ?? '';

  Map<String, int> frequencyMap = {};

  for (int i = 0; i < input.length; i++) {
    String char = input[i];
    frequencyMap[char] = (frequencyMap[char] ?? 0) + 1;
  }

  print('Character frequencies:');
  frequencyMap.forEach((char, count) {
    print("'$char': $count");
  });
}
