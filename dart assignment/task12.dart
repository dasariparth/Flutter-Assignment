import 'dart:io';

Map<String, int> findMinMax(List<int> numbers) {
  if (numbers.isEmpty) return {'min': 0, 'max': 0};
  
  int min = numbers[0];
  int max = numbers[0];

  for (int num in numbers) {
    if (num < min) min = num;
    if (num > max) max = num;
  }

  return {'min': min, 'max': max};
}

void main() {
  stdout.write('Enter numbers separated by space: ');
  String input = stdin.readLineSync() ?? '';
  List<int> numbers = input.split(' ').map((e) => int.parse(e)).toList();

  var result = findMinMax(numbers);
  print('Largest: ${result['max']}');
  print('Smallest: ${result['min']}');
}
