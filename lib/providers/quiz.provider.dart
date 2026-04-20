import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:french_learning_language/data/quiz_data.dart';
import 'package:french_learning_language/models/question.dart';

class QuizProvider extends ChangeNotifier {
  int currentIndex = 0;
  int score = 0;
  int bestScore = 0;
  String? selected;

  Question get currentQuestion => questions[currentIndex];

  // Progress
  double get progress => (currentIndex + 1) / questions.length;

  // Load everything
  Future<void> loadData() async {
    final prefs = await SharedPreferences.getInstance();

    currentIndex = prefs.getInt("currentIndex") ?? 0;
    score = prefs.getInt("score") ?? 0;
    bestScore = prefs.getInt("bestScore") ?? 0;

    notifyListeners();
  }

  // Save user progress
  Future<void> saveProgress() async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.setInt("currentIndex", currentIndex);
    await prefs.setInt("score", score);
  }

  // Save best score
  Future<void> saveBestScore() async {
    final prefs = await SharedPreferences.getInstance();

    if (score > bestScore) {
      bestScore = score;
      await prefs.setInt("bestScore", bestScore);
    }
  }

  void answer(String option) {
    if (selected != null) return;

    selected = option;

    if (option == currentQuestion.correctAnswer) {
      score++;
    }

    saveBestScore();
    saveProgress();
    notifyListeners();
  }

  void next() {
    if (selected == null) return;

    if (currentIndex < questions.length - 1) {
      currentIndex++;
      selected = null;
      saveProgress();
      notifyListeners();
    }
  }

  Future<void> reset() async {
    currentIndex = 0;
    score = 0;
    selected = null;

    final prefs = await SharedPreferences.getInstance();
    await prefs.remove("currentIndex");
    await prefs.remove("score");

    notifyListeners();
  }
}
