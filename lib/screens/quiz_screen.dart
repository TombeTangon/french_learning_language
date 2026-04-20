import 'package:flutter/material.dart';
import 'package:french_learning_language/data/quiz_data.dart';
import 'package:french_learning_language/models/question.dart';
import 'package:french_learning_language/screens/results_screen.dart';
import 'package:french_learning_language/services/local_storage.dart';
import 'package:french_learning_language/widgets/quiz_widgets.dart';

class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  final LocalStorage storage = LocalStorage();

  int currentIndex = 0;
  int score = 0;
  int bestScore = 0;

  String? selected;

  @override
  void initState() {
    super.initState();
    loadData();
  }

  Question get currentQuestion => questions[currentIndex];

  // 📥 LOAD DATA (per user)
  Future<void> loadData() async {
    final data = await storage.loadProgress();
    final best = await storage.loadBestScore();

    setState(() {
      currentIndex = data["currentIndex"]!;
      score = data["score"]!;
      bestScore = best;
    });
  }

  // 🎯 ANSWER
  void checkAnswer(String answer) async {
    if (selected != null) return;

    setState(() {
      selected = answer;

      if (answer == currentQuestion.correctAnswer) {
        score++;
      }
    });

    await storage.saveBestScore(score);
    await storage.saveProgress(currentIndex, score);
  }

  // ➡️ NEXT QUESTION
  void nextQuestion() async {
    if (selected == null) return;

    if (currentIndex < questions.length - 1) {
      setState(() {
        currentIndex++;
        selected = null;
      });

      await storage.saveProgress(currentIndex, score);
    } else {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => ResultScreen(score: score, total: questions.length),
        ),
      );
    }
  }

  // 🔄 RESET
  Future<void> resetQuiz() async {
    await storage.clearProgress();

    setState(() {
      currentIndex = 0;
      score = 0;
      selected = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    final q = currentQuestion;

    return Scaffold(
      backgroundColor: const Color(0xFF74009B),

      appBar: AppBar(
        title: const Text("French Quiz"),
        centerTitle: true,
        backgroundColor: const Color.fromARGB(255, 255, 255, 255),
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            ProgressBar(current: currentIndex + 1, total: questions.length),

            const SizedBox(height: 20),

            QuestionCard(question: q.questionText),

            const SizedBox(height: 20),
            ...q.options.map((option) {
              return AnswerButton(
                text: option,
                isSelected: selected == option,
                isCorrect: option == q.correctAnswer,
                onPressed: selected == null ? () => checkAnswer(option) : null,
              );
            }),

            const SizedBox(height: 20),

            Text(
              "Score: $score  |  Best: $bestScore",
              style: const TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: nextQuestion,
              child: Text(
                currentIndex == questions.length - 1 ? "Finish Quiz" : "Next",
              ),
            ),

            TextButton(
              onPressed: resetQuiz,
              style: TextButton.styleFrom(foregroundColor: Colors.white),
              child: const Text("Restart Quiz"),
            ),
          ],
        ),
      ),
    );
  }
}
