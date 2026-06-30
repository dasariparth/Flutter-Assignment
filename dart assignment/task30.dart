List<double> transform(List<int> numbers, double Function(int) transformer) {
  return numbers.map((n) => transformer(n)).toList();
}

void main() {
  List<int> numbers = [1, 2, 3, 4, 5];

  var squares = transform(numbers, (n) => (n * n).toDouble());
  var cubes = transform(numbers, (n) => (n * n * n).toDouble());
  var halves = transform(numbers, (n) => n / 2);

  print('Original: $numbers');
  print('Squares: $squares');
  print('Cubes: $cubes');
  print('Halves: $halves');
}
