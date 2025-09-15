import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../services/storage_service.dart';
import '../models/flashcard.dart';

class FlashcardStudyState {
  final List<Flashcard> flashcards;
  final int currentIndex;
  final bool isFlipped;

  FlashcardStudyState({
    this.flashcards = const [],
    this.currentIndex = 0,
    this.isFlipped = false,
  });

  FlashcardStudyState copyWith({
    List<Flashcard>? flashcards,
    int? currentIndex,
    bool? isFlipped,
  }) {
    return FlashcardStudyState(
      flashcards: flashcards ?? this.flashcards,
      currentIndex: currentIndex ?? this.currentIndex,
      isFlipped: isFlipped ?? this.isFlipped,
    );
  }
}

class FlashcardStudyViewModel extends StateNotifier<FlashcardStudyState> {
  final StorageService storageService;

  FlashcardStudyViewModel(this.storageService) : super(FlashcardStudyState()) {
    _loadFlashcards();
  }

  Future<void> _loadFlashcards() async {
    final flashcards = await storageService.getFlashcards();
    state = state.copyWith(flashcards: flashcards);
  }

  void nextCard() {
    if (state.currentIndex < state.flashcards.length - 1) {
      state = state.copyWith(currentIndex: state.currentIndex + 1, isFlipped: false);
    }
  }

  void previousCard() {
    if (state.currentIndex > 0) {
      state = state.copyWith(currentIndex: state.currentIndex - 1, isFlipped: false);
    }
  }

  void toggleFlip() {
    state = state.copyWith(isFlipped: !state.isFlipped);
  }

  Future<void> markMastered(bool isMastered) async {
    final updatedFlashcards = List<Flashcard>.from(state.flashcards);
    final currentCard = updatedFlashcards[state.currentIndex];
    updatedFlashcards[state.currentIndex] = Flashcard(
      currentCard.question,
      currentCard.answer,
      isMastered: isMastered,
    );
    await storageService.saveFlashcards(updatedFlashcards);
    state = state.copyWith(flashcards: updatedFlashcards);
  }
}