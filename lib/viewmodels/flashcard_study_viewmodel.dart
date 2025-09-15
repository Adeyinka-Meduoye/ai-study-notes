import 'package:flutter_riverpod/flutter_riverpod.dart';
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
  FlashcardStudyViewModel(List<Flashcard> flashcards)
      : super(FlashcardStudyState(flashcards: flashcards));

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

  void flipCard() {
    state = state.copyWith(isFlipped: !state.isFlipped);
  }
}