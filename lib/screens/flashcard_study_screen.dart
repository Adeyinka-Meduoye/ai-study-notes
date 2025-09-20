import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/providers.dart';
import '../providers/navigation_provider.dart';

class FlashcardStudyScreen extends ConsumerWidget {
  const FlashcardStudyScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authState = ref.watch(authViewModelProvider);

    // Redirect unauthenticated users
    if (authState.userId == null) {
      Future.microtask(() {
        ref.read(navigationProvider.notifier).setIndex(0); // Go to SignIn
      });
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    final state = ref.watch(flashcardStudyViewModelProvider);
    final viewModel = ref.read(flashcardStudyViewModelProvider.notifier);

    if (state.flashcards.isEmpty || state.currentIndex == -1) {
      return const Scaffold(
        body: Center(
          child: Text(
            "No flashcards available yet.\nUpload a file to generate flashcards.",
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
          ),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text("Flashcard Study"),
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ClipRect(
              child: Center(
                child: SizedBox(
                  width: 300,
                  height: 200,
                  child: TweenAnimationBuilder(
                    tween: Tween<double>(
                        begin: 0, end: state.isFlipped ? 3.14 : 0),
                    duration: const Duration(milliseconds: 500),
                    curve: Curves.easeInOut,
                    builder: (context, double angle, child) {
                      final isFront = angle <= 1.57;
                      return Transform(
                        alignment: Alignment.center,
                        transform: Matrix4.identity()
                          ..setEntry(3, 2, 0.001)
                          ..rotateY(angle),
                        child: GestureDetector(
                          key: const Key('flipCard'),
                          onTap: () {
                            HapticFeedback.lightImpact();
                            viewModel.flipCard();
                          },
                          child: Container(
                            width: 300,
                            height: 200,
                            decoration: BoxDecoration(
                              color: Theme.of(context).cardTheme.color,
                              borderRadius: Theme.of(context).cardTheme.shape
                                      is RoundedRectangleBorder
                                  ? (Theme.of(context).cardTheme.shape
                                          as RoundedRectangleBorder)
                                      .borderRadius
                                  : BorderRadius.circular(12),
                              boxShadow:
                                  Theme.of(context).cardTheme.shadowColor !=
                                          null
                                      ? [
                                          BoxShadow(
                                            color: Theme.of(context)
                                                .cardTheme
                                                .shadowColor!,
                                            blurRadius: 4,
                                            offset: const Offset(2, 2),
                                          )
                                        ]
                                      : null,
                            ),
                            child: Center(
                              child: Transform(
                                alignment: Alignment.center,
                                transform: isFront
                                    ? Matrix4.identity()
                                    : Matrix4.rotationY(3.14),
                                child: Text(
                                  isFront
                                      ? state.flashcards[state.currentIndex]
                                          .question
                                      : state.flashcards[state.currentIndex]
                                          .answer,
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodyLarge
                                      ?.copyWith(color: Colors.white),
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
            const SizedBox(height: 10),
            Text(
              '${state.currentIndex + 1} of ${state.flashcards.length}',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  key: const Key('previousCard'),
                  onPressed: state.currentIndex > 0
                      ? () => viewModel.previousCard()
                      : null,
                  child: Text(
                    'Previous',
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                ),
                const SizedBox(width: 20),
                ElevatedButton(
                  key: const Key('nextCard'),
                  onPressed: state.currentIndex < state.flashcards.length - 1
                      ? () => viewModel.nextCard()
                      : null,
                  child: Text(
                    'Next',
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
