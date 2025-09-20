import 'package:ai_study_notes/providers/providers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/flashcard.dart';

class FlashcardStudyState {
  final List<Flashcard> flashcards;
  final int currentIndex; // -1 means "no valid card"
  final bool isFlipped;

  FlashcardStudyState({
    required this.flashcards,
    required this.currentIndex,
    required this.isFlipped,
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

  static FlashcardStudyState initial() => FlashcardStudyState(
        flashcards: [],
        currentIndex: -1, //  no valid index when empty
        isFlipped: false,
      );
}

class FlashcardStudyViewModel extends StateNotifier<FlashcardStudyState> {
  final Ref _ref;

  FlashcardStudyViewModel(this._ref) : super(FlashcardStudyState.initial());

  void setFlashcards(List<Flashcard> flashcards) {
    final newIndex = flashcards.isEmpty ? -1 : 0;
    state = state.copyWith(
      flashcards: flashcards,
      currentIndex: newIndex,
      isFlipped: false,
    );
  }

  void setCurrentIndex(int index) {
    if (state.flashcards.isEmpty) return;
    state = state.copyWith(
      currentIndex: index.clamp(0, state.flashcards.length - 1),
    );
  }

  void flipCard() {
    if (state.currentIndex == -1) return; //  guard
    state = state.copyWith(isFlipped: !state.isFlipped);
  }

  void previousCard() {
    if (state.currentIndex > 0) {
      setCurrentIndex(state.currentIndex - 1);
    }
  }

  void nextCard() {
    if (state.currentIndex < state.flashcards.length - 1) {
      setCurrentIndex(state.currentIndex + 1);
    }
  }

  List<Flashcard> getFlashcards() {
    return _ref.read(flashcardsProvider);
  }
}
