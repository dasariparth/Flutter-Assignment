Future<String> fetchUser(int id) async {
  await Future.delayed(Duration(milliseconds: 500));
  return 'User $id';
}

void main() async {
  print('Starting sequential fetch...');
  List<String> users = [];

  for (int i = 1; i <= 5; i++) {
    print('Fetching data point $i...');
    String user = await fetchUser(i);
    users.add(user);
  }

  print('\nAll data loaded:');
  print(users);
}
