import 'package:flutter/material.dart';
import '../models/flashcard.dart';

class FlashcardCard extends StatelessWidget {
  final Flashcard flashcard;
  final bool isFlipped;
  final VoidCallback onTap;
  final VoidCallback? onMastered;
  final VoidCallback? onNeedsReview;

  const FlashcardCard({
    super.key,
    required this.flashcard,
    required this.isFlipped,
    required this.onTap,
    this.onMastered,
    this.onNeedsReview,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
        transform: Matrix4.rotationY(isFlipped ? 3.14159 : 0),
        child: Card(
          elevation: 4,
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                Text(
                  isFlipped ? flashcard.answer : flashcard.question,
                  style: Theme.of(context).textTheme.headlineSmall,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    if (onMastered != null)
                      ElevatedButton(
                        onPressed: onMastered,
                        child: Text(flashcard.isMastered ? 'Mastered' : 'Mark Mastered'),
                      ),
                    const SizedBox(width: 10),
                    if (onNeedsReview != null && flashcard.isMastered)
                      ElevatedButton(
                        onPressed: onNeedsReview,
                        child: const Text('Needs Review'),
                      ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}