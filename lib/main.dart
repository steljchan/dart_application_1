import 'dart:io';
import 'dart:math';

void main() {
  List<String> words = [
    "banana",
    "strawberry",
    "apple",
    "milk",
    "chocolatte",
    "grape",
    "blueberry",
    "watermelon",
    "lemon",
    "melon",
    "orange",
  ];

  String randomWord = words[Random().nextInt(words.length)].toLowerCase();

  List<String> letterGuess = [];
  List<String> letterSpace = [];
  int lives = 6;

  for (int i = 0; i < randomWord.length; i++) {
    letterGuess.add("*");
  }

  print("Welcome to Hangman, let's start playing!");
  print(letterGuess.join());

  while (letterGuess.join() != randomWord && lives > 0) {
    stdout.write("Enter a letter: ");
    String? userInput = stdin.readLineSync();

    if (userInput == null || userInput.isEmpty) {
      print("Please enter something.");
      continue;
    }

    if (userInput.length != 1) {
      print("Please enter one letter at a time.");
      continue;
    }

    String guess = userInput.toLowerCase();

    if (!RegExp(r'^[a-z]$').hasMatch(guess)) {
      print("Invalid input, please enter a valid letter.");
      continue;
    }
    if (letterSpace.contains(guess)) {
      print("You already chose this letter, try another one.");
      continue;
    }
    letterSpace.add(guess);

    bool found = false;

    for (int i = 0; i < randomWord.length; i++) {
      if (randomWord[i] == guess) {
        letterGuess[i] = guess;
        found = true;
      }
    }

    if (found) {
      print("Correct! Current word: ${letterGuess.join()}");
    } else {
      lives--;
      print("Incorrect, try again. Lives left: $lives");
    }

    print("Used letters: ${letterSpace.join(', ')}");
  }

  if (letterGuess.join() == randomWord) {
    print("Well done! The word was: $randomWord");
  } else {
    print("No more lives, you lost! The word was: $randomWord");
  }
}
