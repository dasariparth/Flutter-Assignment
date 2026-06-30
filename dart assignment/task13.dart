import 'dart:io';

List<int> bubbleSort(List<int> list, {bool ascending = true}) {
  List<int> sortedList = List.from(list);
  int n = sortedList.length;
  for (int i = 0; i < n - 1; i++) {
    for (int j = 0; j < n - i - 1; j++) {
      bool shouldSwap = ascending 
          ? sortedList[j] > sortedList[j + 1] 
          : sortedList[j] < sortedList[j + 1];
      if (shouldSwap) {
        int temp = sortedList[j];
        sortedList[j] = sortedList[j + 1];
        sortedList[j + 1] = temp;
      }
    }
  }
  return sortedList;
}

void main() {
  stdout.write('Enter integers separated by space: ');
  String input = stdin.readLineSync() ?? '';
  List<int> numbers = input.split(' ').map((e) => int.parse(e)).toList();

  print('Ascending: ${bubbleSort(numbers, ascending: true)}');
  print('Descending: ${bubbleSort(numbers, ascending: false)}');
}
