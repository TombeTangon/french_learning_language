class Flashcard {
  final String front;
  final String back;

  Flashcard({required this.front, required this.back});
}

// Sample flashcards for testing - will add more  along the line
final List<Flashcard> flashcards = [
  Flashcard(front: "Dog", back: "Chien"),
  Flashcard(front: "Cat", back: "Chat"),
  Flashcard(front: "Apple", back: "Pomme"),
  Flashcard(front: "Water", back: "Eau"),
];
