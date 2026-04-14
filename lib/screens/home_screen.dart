import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Noelingo")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              "Welcome to Noelingo!",
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 40),

            SizedBox(
              height: 45,
              child: FilledButton(
                onPressed: () {
                  // TODO: Navigate to Quiz
                  Navigator.pushNamed(context, '/quiz');
                },
                child: const Text("Start Quiz"),
              ),
            ),

            const SizedBox(height: 20),

            SizedBox(
              height: 45,
              child: FilledButton(
                onPressed: () {
                  // TODO: Navigate to Flashcards
                  Navigator.pushNamed(context, '/flashcards');
                },
                child: const Text("Flashcards"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
