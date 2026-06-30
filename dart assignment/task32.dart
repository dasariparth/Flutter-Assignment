import 'dart:io';
import 'dart:math';

void main() {
  final random = Random();
  final target = random.nextInt(100) + 1;
  int attempts = 0;

  print('Guess a number between 1 and 100!');

  // Lambda function for hint
  var getHint = (int guess) => guess > target ? 'Too high!' : 'Too low!';

  while (true) {
    stdout.write('Enter your guess: ');
    String? input = stdin.readLineSync();
    int? guess = int.tryParse(input ?? '');

    if (guess == null) {
      print('Please enter a valid number.');
      continue;
    }

    attempts++;

    if (guess == target) {
      print('Congratulations! You guessed it in $attempts attempts.');
      break;
    } else {
      print(getHint(guess));
    }
  }
}
