import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:studynote/models/flashcard.dart';
import 'package:studynote/models/summary.dart';
import 'package:studynote/providers/providers.dart';
import 'package:studynote/screens/home_screen.dart';
import 'package:studynote/viewmodels/study_notes_viewmodel.dart';

void main() {
  testWidgets('HomeScreen displays summary and flashcards', (tester) async {
    final container = ProviderContainer(
      overrides: [
        studyNotesViewModelProvider.overrideWith(
          (ref) => StudyNotesViewModel(ref.read(apiServiceProvider), ref.read(storageServiceProvider))
            ..state = StudyNotesState(
              summary: Summary('Test summary'),
              flashcards: [Flashcard('Q1', 'A1')],
            ),
        ),
      ],
    );

    await tester.pumpWidget(
      ProviderScope(
        parent: container,
        child: const MaterialApp(home: HomeScreen()),
      ),
    );

    expect(find.text('Test summary'), findsOneWidget);
    expect(find.text('Q1'), findsOneWidget);
    expect(find.text('A1'), findsOneWidget);
  });
}