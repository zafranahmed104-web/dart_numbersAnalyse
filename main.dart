import 'dart:io';

void main() {
  List<int> numbers = [];
  int sum = 0;
  int count = 0;
  int? maxNum;
  int? minNum;
  int evenCount = 0;
  int oddCount = 0;

  stdout.write("Enter numbers (0 to stop): ");

  while (true) {
    // Read a single number from user
    String? input = stdin.readLineSync();
    if (input == null) continue;

    int num;
    try {
      num = int.parse(input);
    } catch (e) {
      print("Invalid input, enter an integer.");
      continue;
    }

    if (num == 0) break; // stop when user enters 0

    numbers.add(num);
    count++;
    sum += num;

    // update max and min
    if (maxNum == null || num > maxNum) maxNum = num;
    if (minNum == null || num < minNum) minNum = num;

    // even/odd counting
    if (num % 2 == 0)
      evenCount++;
    else
      oddCount++;
  }

  if (count == 0) {
    print("No numbers entered.");
    return;
  }

  double average = sum / count;

  print("\nAnalysis Results:");
  print("Count : $count numbers");
  print("Sum : $sum");
  print("Average : ${average.toStringAsFixed(1)}");
  print("Maximum : $maxNum");
  print("Minimum : $minNum");
  print("Even numbers : $evenCount");
  print("Odd numbers : $oddCount");
}
