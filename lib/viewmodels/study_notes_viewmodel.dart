import 'dart:convert';
import 'dart:io';
import 'package:flutter/foundation.dart' hide Summary;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:file_picker/file_picker.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:syncfusion_flutter_pdf/pdf.dart';
import 'package:device_info_plus/device_info_plus.dart';
import '../services/api_service.dart';
import '../services/storage_service.dart';
import '../models/summary.dart';
import '../models/flashcard.dart';
import '../models/history_entry.dart';

class StudyNotesState {
  final Summary? summary;
  final List<Flashcard> flashcards;
  final bool isLoading;
  final String? error;

  StudyNotesState({
    this.summary,
    this.flashcards = const [],
    this.isLoading = false,
    this.error,
  });

  StudyNotesState copyWith({
    Summary? summary,
    List<Flashcard>? flashcards,
    bool? isLoading,
    String? error,
  }) {
    return StudyNotesState(
      summary: summary ?? this.summary,
      flashcards: flashcards ?? this.flashcards,
      isLoading: isLoading ?? this.isLoading,
      error: error ?? this.error,
    );
  }
}

class StudyNotesViewModel extends StateNotifier<StudyNotesState> {
  final ApiService apiService;
  final StorageService storageService;

  StudyNotesViewModel(this.apiService, this.storageService) : super(StudyNotesState());

  Future<void> loadSavedData() async {
    final summary = await storageService.getSummary();
    final flashcards = await storageService.getFlashcards();
    state = state.copyWith(summary: summary, flashcards: flashcards);
  }

  Future<void> processFile() async {
    state = state.copyWith(isLoading: true, error: null);
    try {
      // Request permissions only if needed (skip on Android 13+ where storage is deprecated)
      if (!kIsWeb && Platform.isAndroid) {
        final deviceInfo = DeviceInfoPlugin();
        final androidInfo = await deviceInfo.androidInfo;
        if (androidInfo.version.sdkInt < 33) {  // SDK < 33 (Android < 13)
          final status = await Permission.storage.request();
          if (status != PermissionStatus.granted) {
            state = state.copyWith(isLoading: false, error: 'Storage permission denied. Please grant access to continue.');
            return;
          }
        }
        // On Android 13+, no permission request needed; access is granted by default
      } else if (!kIsWeb && Platform.isIOS) {
        final status = await Permission.storage.request();
        if (status != PermissionStatus.granted) {
          state = state.copyWith(isLoading: false, error: 'Storage permission denied. Please grant access to continue.');
          return;
        }
      }

      final result = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['txt', 'pdf'],
        allowMultiple: false,
      );

      if (result == null || result.files.isEmpty) {
        state = state.copyWith(isLoading: false, error: 'No file selected');
        return;
      }

      final file = result.files.single;
      final fileName = file.name;
      String textContent;

      Uint8List fileBytes;
      if (file.bytes != null && file.bytes!.isNotEmpty) {
        fileBytes = file.bytes!;
      } else if (file.path != null && !kIsWeb) {
        fileBytes = await File(file.path!).readAsBytes();
      } else {
        throw Exception('Unable to read file bytes. Please try a different file.');
      }

      // ✅ Enhanced validation to prevent NotInitializedError
      if (fileBytes.isEmpty) {
        throw Exception('File is empty or could not be read. Please select a valid file with content.');
      }

      if (fileName.endsWith('.pdf')) {
        final PdfDocument document = PdfDocument(inputBytes: fileBytes);
        try {
          final StringBuffer buffer = StringBuffer();
          for (int i = 0; i < document.pages.count; i++) {
            final extractedText = PdfTextExtractor(document).extractText(startPageIndex: i, endPageIndex: i);
            if (extractedText.isNotEmpty) {
              buffer.writeln(extractedText);
            }
          }
          textContent = buffer.toString();
          if (textContent.isEmpty) {
            throw Exception('No text extracted from PDF. Please select a PDF with selectable text (not scanned images).');
          }
        } finally {
          document.dispose();
        }
      } else {
        // ✅ Use Utf8Decoder for safer decoding (handles empty/invalid bytes better than utf8.decode)
        final decoder = Utf8Decoder(allowMalformed: true);
        textContent = decoder.convert(fileBytes);
        if (textContent.isEmpty) {
          throw Exception('File is empty or contains no readable text.');
        }
      }

      final summaryContent = await apiService.summarize(utf8.encode(textContent));
      final flashcards = await apiService.generateFlashcards(summaryContent);

      await storageService.saveSummary(Summary(summaryContent));
      await storageService.saveFlashcards(flashcards);

      final historyEntry = HistoryEntry(
        fileName,
        DateTime.now(),
        Summary(summaryContent),
        flashcards,
      );
      await storageService.saveHistory(historyEntry);

      state = state.copyWith(
        summary: Summary(summaryContent),
        flashcards: flashcards,
        isLoading: false,
      );
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: 'Error processing file: $e',
      );
    }
  }
}