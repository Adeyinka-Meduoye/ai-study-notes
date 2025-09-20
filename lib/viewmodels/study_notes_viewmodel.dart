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
import '../services/firebase_service.dart';
import '../services/auth_service.dart'; // ✅ Import AuthService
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
  final FirebaseService firebaseService;
  final AuthService authService; // ✅ Add AuthService

  StudyNotesViewModel(
    this.apiService,
    this.storageService,
    this.firebaseService,
    this.authService,
  ) : super(StudyNotesState());

  Future<void> loadSavedData() async {
    final summary = await storageService.getSummary();
    final flashcards = await storageService.getFlashcards();
    state = state.copyWith(summary: summary, flashcards: flashcards);
  }

  Future<void> processFile() async {
    state = state.copyWith(isLoading: true, error: null);
    try {
      // ✅ Check if user is signed in
      final user = authService.currentUser;
      if (user == null) {
        state = state.copyWith(
          isLoading: false,
          error: 'You must be signed in to upload a note.',
        );
        return;
      }

      // ✅ Handle permissions
      if (!kIsWeb && Platform.isAndroid) {
        final deviceInfo = DeviceInfoPlugin();
        final androidInfo = await deviceInfo.androidInfo;
        if (androidInfo.version.sdkInt < 33) {
          final status = await Permission.storage.request();
          if (status != PermissionStatus.granted) {
            state = state.copyWith(
              isLoading: false,
              error: 'Storage permission denied. Please grant access to continue.',
            );
            return;
          }
        }
      } else if (!kIsWeb && Platform.isIOS) {
        final status = await Permission.storage.request();
        if (status != PermissionStatus.granted) {
          state = state.copyWith(
            isLoading: false,
            error: 'Storage permission denied. Please grant access to continue.',
          );
          return;
        }
      }

      // ✅ Pick file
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

      // ✅ Read file bytes
      Uint8List fileBytes;
      if (file.bytes != null && file.bytes!.isNotEmpty) {
        fileBytes = file.bytes!;
      } else if (file.path != null && !kIsWeb) {
        fileBytes = await File(file.path!).readAsBytes();
      } else {
        throw Exception('Unable to read file bytes. Please try a different file.');
      }

      if (fileBytes.isEmpty) {
        throw Exception('File is empty or could not be read. Please select a valid file with content.');
      }

      // ✅ Upload to Firebase under user’s folder
      final userId = user.uid;
      final downloadUrl = await firebaseService.uploadFile(
        fileBytes,
        fileName,
        userId,
      );

      // ✅ Extract text content
      String textContent;
      if (fileName.endsWith('.pdf')) {
        final PdfDocument document = PdfDocument(inputBytes: fileBytes);
        try {
          final StringBuffer buffer = StringBuffer();
          for (int i = 0; i < document.pages.count; i++) {
            final extractedText = PdfTextExtractor(document)
                .extractText(startPageIndex: i, endPageIndex: i);
            if (extractedText.isNotEmpty) {
              buffer.writeln(extractedText);
            }
          }
          textContent = buffer.toString();
          if (textContent.isEmpty) {
            throw Exception('No text extracted from PDF. Please select a PDF with selectable text.');
          }
        } finally {
          document.dispose();
        }
      } else {
        final decoder = Utf8Decoder(allowMalformed: true);
        textContent = decoder.convert(fileBytes);
        if (textContent.isEmpty) {
          throw Exception('File is empty or contains no readable text.');
        }
      }

      // ✅ Generate summary & flashcards
      final summaryContent = await apiService.summarize(utf8.encode(textContent));
      final flashcards = await apiService.generateFlashcards(summaryContent);

      await storageService.saveSummary(Summary(summaryContent));
      await storageService.saveFlashcards(flashcards);

      // ✅ Save history
      final updatedHistory = HistoryEntry(
        fileName,
        DateTime.now(),
        Summary(summaryContent),
        flashcards,
        downloadUrl: downloadUrl,
      );
      await storageService.addHistoryEntry(updatedHistory);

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
