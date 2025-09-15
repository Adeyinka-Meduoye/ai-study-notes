import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:studynote/models/flashcard.dart';
import 'package:studynote/models/history_entry.dart';
import 'package:studynote/models/summary.dart';
import 'package:studynote/services/storage_service.dart';

void main() {
  setUp(() async {
    SharedPreferences.setMockInitialValues({});
  });

  test('Save and get summary', () async {
    final service = StorageService();
    final summary = Summary('Test summary');
    await service.saveSummary(summary);
    final retrieved = await service.getSummary();
    expect(retrieved?.content, 'Test summary');
  });

  test('Save and get flashcards', () async {
    final service = StorageService();
    final flashcards = [Flashcard('Q1', 'A1'), Flashcard('Q2', 'A2')];
    await service.saveFlashcards(flashcards);
    final retrieved = await service.getFlashcards();
    expect(retrieved.length, 2);
    expect(retrieved[0].question, 'Q1');
  });

  test('Save and get history', () async {
    final service = StorageService();
    final entry = HistoryEntry(
      'test.txt',
      DateTime.now(),
      Summary('Test summary'),
      [Flashcard('Q', 'A')],
    );
    await service.saveHistory(entry);
    final history = await service.getHistory();
    expect(history.length, 1);
    expect(history[0].fileName, 'test.txt');
  });
}