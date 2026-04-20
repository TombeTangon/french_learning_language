import 'package:flutter/material.dart';

class HomeWidget extends StatelessWidget {
  final String username;
  final VoidCallback onQuizPressed;
  final VoidCallback onFlashcardsPressed;

  const HomeWidget({
    super.key,
    required this.username,
    required this.onQuizPressed,
    required this.onFlashcardsPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            username.isNotEmpty
                ? "Welcome, $username!"
                : "Welcome to Noelingo!",
            style: const TextStyle(fontSize: 22),
            textAlign: TextAlign.center,
          ),

          const SizedBox(height: 30),

          SizedBox(
            width: double.infinity,
            height: 45,
            child: FilledButton(
              onPressed: onQuizPressed,
              child: const Text("Start Quiz"),
            ),
          ),

          const SizedBox(height: 20),

          SizedBox(
            width: double.infinity,
            height: 45,
            child: FilledButton(
              onPressed: onFlashcardsPressed,
              child: const Text("Flashcards"),
            ),
          ),
        ],
      ),
    );
  }
}
