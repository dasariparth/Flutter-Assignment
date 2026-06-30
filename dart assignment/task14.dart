import 'dart:io';

void main() {
  stdout.write('Enter words separated by space: ');
  String input = stdin.readLineSync() ?? '';
  List<String> words = input.split(' ');

  // Remove duplicates using a Set
  Set<String> uniqueWordsSet = words.toSet();
  
  // Convert back to list and sort
  List<String> uniqueWordsList = uniqueWordsSet.toList();
  uniqueWordsList.sort();

  print('Unique words in alphabetical order: $uniqueWordsList');
}
