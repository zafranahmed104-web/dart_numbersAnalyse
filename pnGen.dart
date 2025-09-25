import 'dart:io';
import 'dart:math';

void main() {
  stdout.write("Enter range (start end): ");
  String? input = stdin.readLineSync();

  if (input == null || input.trim().isEmpty) {
    print("Invalid input!");
    return;
  }

  // Split and parse start & end
  List<String> parts = input.trim().split(RegExp(r'\s+'));
  if (parts.length < 2) {
    print("Please enter two numbers separated by space.");
    return;
  }

  int? start = int.tryParse(parts[0]);
  int? end = int.tryParse(parts[1]);

  if (start == null || end == null) {
    print("Invalid numbers!");
    return;
  }

  if (start > end) {
    // Swap if user entered reversed range
    int temp = start;
    start = end;
    end = temp;
  }

  List<int> primes = [];

  // Loop through range to find primes
  for (int n = max(start, 2); n <= end; n++) {
    bool isPrime = true;

    // Nested loop: check divisibility up to sqrt(n)
    for (int i = 2; i <= sqrt(n).floor(); i++) {
      if (n % i == 0) {
        isPrime = false;
        break;
      }
    }

    if (isPrime) {
      primes.add(n);
    }
  }

  // Display results
  if (primes.isEmpty) {
    print("No prime numbers found in the given range.");
  } else {
    print("\nPrime numbers between $start and $end:");
    print(primes.join(", "));
    print("Total prime numbers found : ${primes.length}");
    print("Largest prime in range : ${primes.last}");
  }
}
