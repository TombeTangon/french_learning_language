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
];
