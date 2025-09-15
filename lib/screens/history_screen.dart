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
      appBar: AppBar(title: const Text('History')),
      body: state.isLoading
          ? const Center(child: CircularProgressIndicator())
          : state.history.isEmpty
              ? const Center(child: Text('No history available'))
              : ListView.builder(
                  itemCount: state.history.length,
                  itemBuilder: (context, index) {
                    final entry = state.history[index];
                    return ListTile(
                      title: Text(entry.fileName),
                      subtitle: Text('Uploaded: ${Helpers.formatDate(entry.uploadDate)}'),
                      trailing: IconButton(
                        icon: const Icon(Icons.delete),
                        onPressed: () => ref.read(historyViewModelProvider.notifier).deleteEntry(index),
                      ),
                      onTap: () {
                        Navigator.pushNamed(context, '/study');
                      },
                    );
                  },
                ),
    );
  }
}