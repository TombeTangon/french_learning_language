import 'package:flutter/material.dart';
import 'package:french_learning_language/data/flashcard_data.dart';

class FlashcardScreen extends StatefulWidget {
  const FlashcardScreen({super.key});

  @override
  State<FlashcardScreen> createState() => _FlashcardScreenState();
}

class _FlashcardScreenState extends State<FlashcardScreen> {
  int currentIndex = 0;
  bool showFront = true;

  void flipCard() {
    setState(() {
      showFront = !showFront;
    });
  }

  void nextCard() {
    setState(() {
      currentIndex = (currentIndex + 1) % flashcards.length;
      showFront = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    final card = flashcards[currentIndex];

    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 113, 47, 168),
      appBar: AppBar(title: const Text("Flashcards")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            GestureDetector(
              onTap: flipCard,
              onHorizontalDragEnd: (_) => nextCard(),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                width: 250,
                height: 150,
                decoration: BoxDecoration(
                  color: const Color.fromARGB(255, 255, 255, 255),
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: const [
                    BoxShadow(
                      blurRadius: 15,
                      color: Color.fromARGB(255, 0, 0, 0),
                    ),
                  ],
                ),
                alignment: Alignment.center,
                child: Text(
                  showFront ? card.front : card.back,
                  style: const TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              "    Tap to flip \n Swipe for next",
              style: TextStyle(
                color: Color.fromARGB(179, 255, 255, 255),
                fontSize: 25,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
