import 'dart:io';

bool isPalindrome(String text) {
  String cleaned = text.toLowerCase().replaceAll(RegExp(r'[^a-z0-9]'), '');
  String reversed = cleaned.split('').reversed.join('');
  return cleaned == reversed;
}

void main() {
  stdout.write('Enter a string: ');
  String input = stdin.readLineSync() ?? '';

  if (isPalindrome(input)) {
    print('"$input" is a palindrome.');
  } else {
    print('"$input" is not a palindrome.');
  }
}
