import 'package:ai_study_notes/providers/providers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../viewmodels/flashcard_study_viewmodel.dart';

// Assuming this provider is defined in lib/providers.dart
final flashcardStudyViewModelProvider =
    StateNotifierProvider<FlashcardStudyViewModel, FlashcardStudyState>(
        (ref) => FlashcardStudyViewModel(ref.read(flashcardsProvider)));

class FlashcardStudyScreen extends ConsumerWidget {
  const FlashcardStudyScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(flashcardStudyViewModelProvider);
    final viewModel = ref.read(flashcardStudyViewModelProvider.notifier);

    return Scaffold(
      appBar: AppBar(title: const Text('Study Flashcards')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (state.flashcards.isEmpty)
              const Text('No flashcards available')
            else
              ClipRect(
                child: Center(
                  child: SizedBox(
                    width: 300,
                    height: 200,
                    child: TweenAnimationBuilder(
                      tween: Tween<double>(begin: 0, end: state.isFlipped ? 3.14 : 0),
                      duration: const Duration(milliseconds: 300),
                      curve: Curves.easeInOut,
                      builder: (context, double angle, child) {
                        final isFront = angle <= 1.57; // Halfway point (90 degrees)
                        return Transform(
                          alignment: Alignment.center,
                          transform: Matrix4.identity()
                            ..setEntry(3, 2, 0.001) // Perspective for 3D effect
                            ..rotateY(angle),
                          child: GestureDetector(
                            key: const Key('flipCard'),
                            onTap: () {
                              viewModel.flipCard();
                            },
                            child: Container(
                              width: 300,
                              height: 200,
                              decoration: BoxDecoration(
                                color: Colors.blueAccent,
                                borderRadius: BorderRadius.circular(12),
                                boxShadow: const [
                                  BoxShadow(color: Colors.black26, blurRadius: 4, offset: Offset(2, 2)),
                                ],
                              ),
                              child: Center(
                                child: Transform(
                                  alignment: Alignment.center,
                                  transform: isFront
                                      ? Matrix4.identity()
                                      : Matrix4.rotationY(3.14), // Additional 180° rotation for back side
                                  child: Text(
                                    isFront
                                        ? state.flashcards[state.currentIndex].question
                                        : state.flashcards[state.currentIndex].answer,
                                    style: const TextStyle(color: Colors.white, fontSize: 18),
                                    textAlign: TextAlign.center,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ),
              ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  key: const Key('previousCard'),
                  onPressed: state.currentIndex > 0
                      ? () {
                          viewModel.previousCard();
                        }
                      : null,
                  child: const Text('Previous'),
                ),
                const SizedBox(width: 20),
                ElevatedButton(
                  key: const Key('nextCard'),
                  onPressed: state.currentIndex < state.flashcards.length - 1
                      ? () {
                          viewModel.nextCard();
                        }
                      : null,
                  child: const Text('Next'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}