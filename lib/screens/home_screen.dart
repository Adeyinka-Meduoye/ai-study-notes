import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_markdown/flutter_markdown.dart';
import '../providers/providers.dart';
import '../widgets/upload_button.dart';
import '../widgets/flashcard_card.dart';
import '../widgets/error_message.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  HomeScreenState createState() => HomeScreenState();
}

class HomeScreenState extends ConsumerState<HomeScreen> {
  @override
  void initState() {
    super.initState();
    ref.read(studyNotesViewModelProvider.notifier).loadSavedData();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(studyNotesViewModelProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('AI Study Notes Generator')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            UploadButton(
              onPressed: () =>
                  ref.read(studyNotesViewModelProvider.notifier).processFile(),
              isDisabled: state.isLoading,
            ),
            const SizedBox(height: 20),
            if (state.isLoading)
              const Center(child: CircularProgressIndicator()),
            if (state.error != null) ErrorMessage(message: state.error!),
            if (state.summary != null) ...[
              const Text(
                'Summary:',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              Expanded(child: Markdown(data: state.summary!.content)),
              const SizedBox(height: 20),
              const Text(
                'Flashcards:',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              Expanded(
                child: ListView.builder(
                  itemCount: state.flashcards.length,
                  itemBuilder: (context, index) {
                    return FlashcardCard(
                      flashcard: state
                          .flashcards[index], // In the ListView.builder, update the onTap:
                      onTap: () => Navigator.pushNamed(context, '/study'),
                      isFlipped: false,
                    );
                  },
                ),
              ),
            ],
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.book), label: 'Study'),
          BottomNavigationBarItem(icon: Icon(Icons.history), label: 'History'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
        currentIndex: 0,
        selectedItemColor: Theme.of(context).primaryColor,
        unselectedItemColor: Colors.grey,
        onTap: (index) {
          const routes = ['/home', '/study', '/history', '/profile'];
          Navigator.pushNamed(context, routes[index]);
        },
      ),
    );
  }
}
