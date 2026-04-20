import 'package:flutter/material.dart';
import 'package:french_learning_language/data/flashcard_data.dart';
import 'package:french_learning_language/widgets/flashcard_widgets.dart';
import 'dart:math' as math;

class FlashcardScreen extends StatefulWidget {
  const FlashcardScreen({super.key});

  @override
  State<FlashcardScreen> createState() => _FlashcardScreenState();
}

class _FlashcardScreenState extends State<FlashcardScreen>
    with SingleTickerProviderStateMixin {
  int currentIndex = 0;
  bool isFront = true;

  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      duration: const Duration(milliseconds: 500),
      vsync: this,
    );

    _animation = Tween<double>(begin: 0, end: 1).animate(_controller)
      ..addListener(() {
        setState(() {});
      });
  }

  void flipCard() {
    if (isFront) {
      _controller.forward();
    } else {
      _controller.reverse();
    }
    isFront = !isFront;
  }

  void nextCard() {
    if (_controller.isAnimating) return;

    setState(() {
      currentIndex = (currentIndex + 1) % flashcards.length;
      isFront = true;
      _controller.reset();
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final card = flashcards[currentIndex];

    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 113, 47, 168),
      appBar: AppBar(title: const Text("Flashcards"), centerTitle: true),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            GestureDetector(
              onTap: flipCard,
              onHorizontalDragEnd: (_) => nextCard(),
              child: Stack(
                alignment: Alignment.center,
                children: [
                  if (_animation.value < 0.5)
                    Transform(
                      alignment: Alignment.center,
                      transform: Matrix4.identity()
                        ..setEntry(3, 2, 0.001)
                        ..rotateY(_animation.value * math.pi),
                      child: FlashcardWidget(text: card.front),
                    ),
                  if (_animation.value >= 0.5)
                    Transform(
                      alignment: Alignment.center,
                      transform: Matrix4.identity()
                        ..setEntry(3, 2, 0.001)
                        ..rotateY((_animation.value * math.pi) + math.pi),
                      child: FlashcardWidget(text: card.back),
                    ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            Text(
              "${currentIndex + 1} / ${flashcards.length}",
              style: const TextStyle(color: Colors.white, fontSize: 18),
            ),

            const SizedBox(height: 10),

            const Text(
              "Tap to flip\nSwipe for next",
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.white70, fontSize: 16),
            ),
          ],
        ),
      ),
    );
  }
}
