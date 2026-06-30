import 'dart:io';

void main() {
  Map<String, String> addressBook = {};

  while (true) {
    print('\n--- Address Book ---');
    print('1. Add Entry');
    print('2. Update Entry');
    print('3. Remove Entry');
    print('4. View All');
    print('5. Exit');
    stdout.write('Choose an option: ');
    String? choice = stdin.readLineSync();

    if (choice == '5') break;

    switch (choice) {
      case '1':
      case '2':
        stdout.write('Enter name: ');
        String name = stdin.readLineSync() ?? '';
        stdout.write('Enter phone number: ');
        String phone = stdin.readLineSync() ?? '';
        addressBook[name] = phone;
        print('Entry saved.');
        break;
      case '3':
        stdout.write('Enter name to remove: ');
        String name = stdin.readLineSync() ?? '';
        if (addressBook.containsKey(name)) {
          addressBook.remove(name);
          print('Entry removed.');
        } else {
          print('Name not found.');
        }
        break;
      case '4':
        if (addressBook.isEmpty) {
          print('Address book is empty.');
        } else {
          addressBook.forEach((name, phone) {
            print('$name: $phone');
          });
        }
        break;
      default:
        print('Invalid option.');
    }
  }
}
