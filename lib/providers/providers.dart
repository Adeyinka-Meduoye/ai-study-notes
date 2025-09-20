import 'package:ai_study_notes/models/flashcard.dart';
import 'package:ai_study_notes/services/firebase_service.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../services/api_service.dart';
import '../services/storage_service.dart';
import '../services/auth_service.dart';
import '../viewmodels/study_notes_viewmodel.dart';
import '../viewmodels/history_viewmodel.dart';
import '../viewmodels/profile_viewmodel.dart';
import '../viewmodels/auth_viewmodel.dart';
import '../viewmodels/flashcard_study_viewmodel.dart';

// Services
final apiServiceProvider = Provider<ApiService>((ref) => ApiService());
final storageServiceProvider = Provider<StorageService>((ref) => StorageService());
final authServiceProvider = Provider<AuthService>((ref) => AuthService());
final firebaseServiceProvider = Provider<FirebaseService>((ref) => FirebaseService());

// ViewModels
final studyNotesViewModelProvider = StateNotifierProvider<StudyNotesViewModel, StudyNotesState>(
  (ref) => StudyNotesViewModel(
    ref.read(apiServiceProvider),
    ref.read(storageServiceProvider),
    ref.read(firebaseServiceProvider),
    ref.read(authServiceProvider),
  ),
);

final flashcardsProvider = Provider<List<Flashcard>>((ref) {
  return ref.watch(studyNotesViewModelProvider).flashcards;
});

final flashcardStudyViewModelProvider =
    StateNotifierProvider<FlashcardStudyViewModel, FlashcardStudyState>((ref) {
  final studyState = ref.watch(studyNotesViewModelProvider);
  final viewModel = FlashcardStudyViewModel(ref);
  viewModel.setFlashcards(studyState.flashcards);
  viewModel.setCurrentIndex(0);
  ref.listen(studyNotesViewModelProvider, (previous, next) {
    if (previous?.flashcards != next.flashcards) {
      viewModel.setFlashcards(next.flashcards);
    }
  });
  return viewModel;
});

final historyViewModelProvider = StateNotifierProvider<HistoryViewModel, HistoryState>(
  (ref) => HistoryViewModel(ref.read(storageServiceProvider)),
);

final profileViewModelProvider = StateNotifierProvider<ProfileViewModel, ProfileState>(
  (ref) => ProfileViewModel(ref.read(storageServiceProvider)),
);

final authViewModelProvider = StateNotifierProvider<AuthViewModel, AuthState>(
  (ref) {
    final authService = ref.read(authServiceProvider);
    return AuthViewModel(authService);
  },
);
