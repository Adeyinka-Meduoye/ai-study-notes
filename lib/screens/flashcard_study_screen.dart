import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/providers.dart';
import '../widgets/flashcard_card.dart';

class FlashcardStudyScreen extends ConsumerWidget {
  const FlashcardStudyScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(flashcardStudyViewModelProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Study Flashcards')),
      body: state.flashcards.isEmpty
          ? const Center(child: Text('No flashcards available'))
          : Column(
              children: [
                Expanded(
                  child: Center(
                    child: FlashcardCard(
                      flashcard: state.flashcards[state.currentIndex],
                      isFlipped: state.isFlipped,
                      onTap: () => ref.read(flashcardStudyViewModelProvider.notifier).toggleFlip(),
                      onMastered: () =>
                          ref.read(flashcardStudyViewModelProvider.notifier).markMastered(true),
                      onNeedsReview: () =>
                          ref.read(flashcardStudyViewModelProvider.notifier).markMastered(false),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      ElevatedButton(
                        onPressed: state.currentIndex > 0
                            ? () => ref.read(flashcardStudyViewModelProvider.notifier).previousCard()
                            : null,
                        child: const Text('Previous'),
                      ),
                      Text('${state.currentIndex + 1}/${state.flashcards.length}'),
                      ElevatedButton(
                        onPressed: state.currentIndex < state.flashcards.length - 1
                            ? () => ref.read(flashcardStudyViewModelProvider.notifier).nextCard()
                            : null,
                        child: const Text('Next'),
                      ),
                    ],
                  ),
                ),
              ],
            ),
    );
  }
}