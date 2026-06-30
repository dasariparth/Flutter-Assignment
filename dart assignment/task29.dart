void main() {
  List<int> list1 = [1, 5, 2, 8];
  List<int> list2 = [2, 9, 3, 5];
  List<int> list3 = [4, 8, 1, 7];

  // Combine lists using spread operator
  List<int> combined = [...list1, ...list2, ...list3];
  print('Combined List: $combined');

  // Remove duplicates using Set and sort
  List<int> uniqueSorted = combined.toSet().toList()..sort();
  print('Unique and Sorted List: $uniqueSorted');
}
