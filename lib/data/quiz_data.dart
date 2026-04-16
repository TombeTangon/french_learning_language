import 'package:french_learning_language/models/question.dart';

final List<Question> questions = [
  Question(
    questionText: "What is 'dog' in French?",
    options: ["chat", "chien", "poisson", "oiseau"],
    correctAnswer: "chien",
  ),
  Question(
    questionText: "What is 'cat' in French?",
    options: ["chien", "chat", "lapin", "tigre"],
    correctAnswer: "chat",
  ),
  Question(
    questionText: "What is 'apple' in French?",
    options: ["banane", "pomme", "orange", "raisin"],
    correctAnswer: "pomme",
  ),

  Question(
    questionText: "What is 'thank you' in French?",
    options: ["merci", "s'il vous plaît", "bonjour", "au revoir"],
    correctAnswer: "merci",
  ),
  Question(
    questionText: "What is 'goodbye' in French?",
    options: ["bonjour", "au revoir", "merci", "s'il vous plaît"],
    correctAnswer: "au revoir",
  ),
  Question(
    questionText: "What is 'please' in French?",
    options: ["merci", "s'il vous plaît", "bonjour", "au revoir"],
    correctAnswer: "s'il vous plaît",
  ),

  // Add more questions as needed from FlashcardData
];
