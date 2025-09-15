import 'package:ai_study_notes/models/flashcard.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../services/api_service.dart';
import '../services/storage_service.dart';
import '../services/auth_service.dart';
import '../viewmodels/study_notes_viewmodel.dart';
import '../viewmodels/history_viewmodel.dart';
import '../viewmodels/profile_viewmodel.dart';
import '../viewmodels/auth_viewmodel.dart';

final apiServiceProvider = Provider<ApiService>((ref) => ApiService());
final storageServiceProvider = Provider<StorageService>((ref) => StorageService());
final authServiceProvider = Provider<AuthService>((ref) => AuthService());

final studyNotesViewModelProvider = StateNotifierProvider<StudyNotesViewModel, StudyNotesState>(
  (ref) => StudyNotesViewModel(
    ref.read(apiServiceProvider),
    ref.read(storageServiceProvider),
  ),
);
final flashcardsProvider = Provider<List<Flashcard>>((ref) {
  return ref.watch(studyNotesViewModelProvider).flashcards;
});
final historyViewModelProvider = StateNotifierProvider<HistoryViewModel, HistoryState>(
  (ref) => HistoryViewModel(ref.read(storageServiceProvider)),
);
final profileViewModelProvider = StateNotifierProvider<ProfileViewModel, ProfileState>(
  (ref) => ProfileViewModel(ref.read(storageServiceProvider)),
);
final authViewModelProvider = StateNotifierProvider<AuthViewModel, AuthState>(
  (ref) => AuthViewModel(),
);