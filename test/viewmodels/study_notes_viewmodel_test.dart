import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:file_picker/file_picker.dart';
import 'package:studynote/models/flashcard.dart';
import 'package:studynote/services/api_service.dart';
import 'package:studynote/services/storage_service.dart';
import 'package:studynote/viewmodels/study_notes_viewmodel.dart';

@GenerateMocks([ApiService, StorageService, FilePicker])
void main() {
  late MockApiService apiService;
  late MockStorageService storageService;
  late StudyNotesViewModel viewModel;

  setUp(() {
    apiService = MockApiService();
    storageService = MockStorageService();
    viewModel = StudyNotesViewModel(apiService, storageService);
  });

  test('Process file updates state', () async {
    when(apiService.summarize(any)).thenAnswer((_) async => 'Test summary');
    when(apiService.generateFlashcards(any)).thenAnswer((_) async => [
          Flashcard('Q1', 'A1'),
          Flashcard('Q2', 'A2'),
        ]);
    when(storageService.saveSummary(any)).thenAnswer((_) async {});
    when(storageService.saveFlashcards(any)).thenAnswer((_) async {});
    when(storageService.saveHistory(any)).thenAnswer((_) async {});

    // Mock file picker (simplified)
    FilePicker.platform = MockFilePicker();
    when(FilePicker.platform.pickFiles(any)).thenAnswer((_) async => FilePickerResult([
          PlatformFile(name: 'test.txt', size: 100, bytes: utf8.encode('Test content')),
        ]));

    await viewModel.processFile();

    expect(viewModel.state.summary?.content, 'Test summary');
    expect(viewModel.state.flashcards.length, 2);
    expect(viewModel.state.isLoading, false);
  });
}