import 'dart:io';
import 'dart:math';

void main() {
  print("=== Number Guessing Game ===");
  bool playAgain = true;

  while (playAgain) {
    int secret = Random().nextInt(100) + 1; // 1–100
    int attempts = 0;
    bool guessed = false;

    print("\nI’m thinking of a number between 1 - 100");

    while (!guessed) {
      stdout.write("Guess : ");
      String? input = stdin.readLineSync();

      if (input == null || input.isEmpty) {
        print("Please enter a number!");
        continue;
      }

      int? guess = int.tryParse(input);
      if (guess == null || guess < 1 || guess > 100) {
        print("Invalid guess! Enter a number between 1 and 100.");
        continue;
      }

      attempts++;

      if (guess < secret) {
        print("Too low ! Try again .");
      } else if (guess > secret) {
        print("Too high ! Try again .");
      } else {
        print("Correct ! You got it in $attempts attempts .");
        guessed = true;
      }
    }

    // Ask to play again
    stdout.write("Play again ? (y/n): ");
    String? again = stdin.readLineSync();
    if (again == null || again.toLowerCase() != 'y') {
      playAgain = false;
      print("Thanks for playing !");
    }
  }
}
