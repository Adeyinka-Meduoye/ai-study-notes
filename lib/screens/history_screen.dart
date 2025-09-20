import 'package:ai_study_notes/providers/navigation_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/providers.dart';
import '../utils/helpers.dart';

class HistoryScreen extends ConsumerWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(historyViewModelProvider);

    return Scaffold(
            appBar: AppBar(
        title: const Text("History"),
        centerTitle: true,
      ),
      body: SafeArea(
        child: state.isLoading
            ? const Center(child: CircularProgressIndicator())
            : state.history.isEmpty
                ? const Center(child: Text('No history available'))
                : ListView.builder(
                    itemCount: state.history.length,
                    itemBuilder: (context, index) {
                      final entry = state.history[index];
                      return ListTile(
                        title: Text(
                          entry.fileName,
                          style: Theme.of(context).textTheme.bodyLarge,
                        ),
                        subtitle: Text(
                          'Uploaded: ${Helpers.formatDate(entry.uploadDate)}',
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                        trailing: IconButton(
                          icon: Icon(
                            Icons.delete,
                            color: Theme.of(context).colorScheme.error,
                          ),
                          onPressed: () async {
                            final confirmed = await showDialog<bool>(
                              context: context,
                              builder: (ctx) => AlertDialog(
                                title: const Text('Delete Entry'),
                                content: const Text(
                                    'Are you sure you want to delete this history entry?'),
                                actions: [
                                  TextButton(
                                    onPressed: () => Navigator.of(ctx).pop(false),
                                    child: const Text('Cancel'),
                                  ),
                                  TextButton(
                                    onPressed: () => Navigator.of(ctx).pop(true),
                                    child: const Text('Delete'),
                                  ),
                                ],
                              ),
                            );
      
                            if (confirmed == true) {
                              // ✅ Remove from provider (in-memory)
                              ref
                                  .read(historyViewModelProvider.notifier)
                                  .deleteEntry(index);
      
                              // ✅ Also sync with storage immediately
                              await ref
                                  .read(storageServiceProvider)
                                  .saveHistory(ref
                                      .read(historyViewModelProvider)
                                      .history);
                            }
                          },
                        ),
                        onTap: () {
                          ref
                              .read(flashcardStudyViewModelProvider.notifier)
                              .setFlashcards(entry.flashcards);
                          ref
                              .read(flashcardStudyViewModelProvider.notifier)
                              .setCurrentIndex(0);
      
                          // ✅ Navigate to FlashcardStudyScreen (index 3 now)
                          ref.read(navigationProvider.notifier).setIndex(3);
                        },
                      );
                    },
                  ),
      ),
    );
  }
}
