import 'dart:io';
import 'dart:math';

void main() {
  while (true) {
    // Show menu
    print("\n=== Calculator Menu ===");
    print("1. Addition");
    print("2. Subtraction");
    print("3. Multiplication");
    print("4. Division");
    print("5. Power");
    print("6. Exit");

    stdout.write("Choose option : ");
    String? choiceInput = stdin.readLineSync();
    if (choiceInput == null || choiceInput.isEmpty) continue;

    int? choice = int.tryParse(choiceInput);
    if (choice == null || choice < 1 || choice > 6) {
      print("Invalid choice! Please select 1–6.");
      continue;
    }

    if (choice == 6) {
      print("Exiting Calculator. Goodbye!");
      break;
    }

    // Read two numbers
    stdout.write("Enter two numbers : ");
    String? nums = stdin.readLineSync();
    if (nums == null || nums.isEmpty) {
      print("Invalid input.");
      continue;
    }
    List<String> parts = nums.split(RegExp(r'\s+'));
    if (parts.length < 2) {
      print("Please enter two numbers separated by space.");
      continue;
    }

    double? a = double.tryParse(parts[0]);
    double? b = double.tryParse(parts[1]);
    if (a == null || b == null) {
      print("Invalid numbers.");
      continue;
    }

    // Perform operation
    double result;
    switch (choice) {
      case 1:
        result = a + b;
        print("Result : $a + $b = $result");
        break;
      case 2:
        result = a - b;
        print("Result : $a - $b = $result");
        break;
      case 3:
        result = a * b;
        print("Result : $a * $b = $result");
        break;
      case 4:
        if (b == 0) {
          print("Error: Division by zero!");
        } else {
          result = a / b;
          print("Result : $a / $b = $result");
        }
        break;
      case 5:
        result = pow(a, b).toDouble();
        print("Result : $a ^ $b = $result");
        break;
    }

    stdout.write("Press Enter to continue ...");
    stdin.readLineSync(); // Pause before showing menu again
  }
}
