Stream<int> countStream(int max) async* {
  for (int i = 1; i <= max; i++) {
    await Future.delayed(Duration(milliseconds: 500));
    yield i;
  }
}

void main() async {
  print('Starting stream...');
  
  await for (int value in countStream(10)) {
    print('Emitted: $value');
  }

  print('Stream finished.');
}
