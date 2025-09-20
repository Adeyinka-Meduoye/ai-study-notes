import 'package:ai_study_notes/providers/navigation_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_markdown/flutter_markdown.dart';
import '../providers/providers.dart';
import '../widgets/upload_button.dart';
import '../widgets/flashcard_card.dart';
import '../widgets/error_message.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(studyNotesViewModelProvider);
    final viewModel = ref.read(studyNotesViewModelProvider.notifier);

    return Scaffold(
            appBar: AppBar(
        title: const Text("AI Study Notes"),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              UploadButton(
                onPressed: state.isLoading ? null : () => viewModel.processFile() as dynamic,
                isDisabled: state.isLoading,
              ),
              const SizedBox(height: 20),
              if (state.isLoading)
                const Center(child: CircularProgressIndicator())
              else if (state.error != null)
                ErrorMessage(message: state.error!)
              else if (state.summary != null) ...[
                Text(
                  'Summary:',
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.bold),
                ),
                Expanded(child: Markdown(data: state.summary!.content)),
                const SizedBox(height: 20),
                Text(
                  'Flashcards:',
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.bold),
                ),
                Expanded(
                  child: ListView.builder(
                    itemCount: state.flashcards.length,
                    itemBuilder: (context, index) {
                      return FlashcardCard(
                        flashcard: state.flashcards[index],
                        onTap: () {
                          // ✅ Navigate to Study (now index 3)
                          ref.read(navigationProvider.notifier).setIndex(3);
                          ref
                              .read(flashcardStudyViewModelProvider.notifier)
                              .setCurrentIndex(index); // Set the tapped flashcard
                        },
                        isFlipped: false,
                      );
                    },
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
