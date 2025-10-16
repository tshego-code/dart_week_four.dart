import 'dart:io';
import 'dart:convert';

void main() async {
  print("=== Dart Week 4 Assignment ===\n");

  // -----------------------------
  // 1️⃣ String Manipulation
  // -----------------------------
  String str1 = "Hello";
  String str2 = "World";

  // Concatenation
  String concatenated = str1 + " " + str2;
  print("Concatenated: $concatenated");

  // Interpolation
  String interpolated = "Welcome, $str2!";
  print("Interpolated: $interpolated");

  // Substring
  String sub = concatenated.substring(0, 5);
  print("Substring: $sub");

  // Case conversion
  print("Uppercase: ${concatenated.toUpperCase()}");
  print("Lowercase: ${concatenated.toLowerCase()}");

  // Reverse string
  String reversed = concatenated.split('').reversed.join();
  print("Reversed: $reversed");

  // Length
  print("Length: ${concatenated.length}\n");

  // -----------------------------
  // 2️⃣ Collections: Lists, Sets, Maps
  // -----------------------------
  // List
  List<String> fruits = ["Apple", "Banana"];
  fruits.add("Orange");
  fruits.remove("Banana");
  print("List items:");
  for (var fruit in fruits) print(fruit);

  // Set
  Set<int> numbers = {1, 2, 3};
  numbers.add(3); // duplicate ignored
  numbers.add(4);
  print("\nSet items:");
  for (var num in numbers) print(num);

  // Map
  Map<String, int> scores = {"Alice": 90, "Bob": 85};
  scores["Charlie"] = 95;
  print("\nMap items:");
  scores.forEach((key, value) {
    print("$key: $value");
  });

  // -----------------------------
  // 3️⃣ File Handling
  // -----------------------------
  String inputFile = "input.txt";
  String outputFile = "output.txt";

  try {
    // Read from file (ensure input.txt exists)
    String content = await File(inputFile).readAsString();
    print("\nFile content from $inputFile:\n$content");

    // Write new data
    String newData = "New entry at ${DateTime.now()}";
    await File(outputFile).writeAsString(newData);
    print("Data written to $outputFile\n");
  } catch (e) {
    print("Error during file operation: $e\n");
  }

  // -----------------------------
  // 4️⃣ Date and Time
  // -----------------------------
  DateTime now = DateTime.now();
  DateTime future = now.add(Duration(days: 7));
  DateTime past = now.subtract(Duration(days: 3));

  print("Current date: $now");
  print("Date after 7 days: $future");
  print("Date 3 days ago: $past");

  Duration diff = future.difference(past);
  print("Difference in days: ${diff.inDays}\n");

  // -----------------------------
  // 5️⃣ Small Application: Combine All
  // -----------------------------
  print("=== Small Application ===");
  stdout.write("Enter a phrase: ");
  String userInput = stdin.readLineSync(encoding: utf8) ?? "";

  // String manipulation
  String reversedInput = userInput.split('').reversed.join();
  String upperInput = userInput.toUpperCase();

  // Store in a list
  List<String> results = [];
  results.add("Original: $userInput");
  results.add("Reversed: $reversedInput");
  results.add("Uppercase: $upperInput");
  results.add("Length: ${userInput.length}");

  // Save to file
  String logFile = "log.txt";
  String logEntry = "${DateTime.now()} - Results: $results\n";
  await File(logFile).writeAsString(logEntry, mode: FileMode.append);

  print("\nResults stored in $logFile:");
  results.forEach(print);
}
