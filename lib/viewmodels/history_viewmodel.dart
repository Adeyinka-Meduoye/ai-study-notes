import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../services/storage_service.dart';
import '../models/history_entry.dart';

class HistoryState {
  final List<HistoryEntry> history;
  final bool isLoading;

  HistoryState({
    this.history = const [],
    this.isLoading = false,
  });

  HistoryState copyWith({
    List<HistoryEntry>? history,
    bool? isLoading,
  }) {
    return HistoryState(
      history: history ?? this.history,
      isLoading: isLoading ?? this.isLoading,
    );
  }
}

class HistoryViewModel extends StateNotifier<HistoryState> {
  final StorageService storageService;

  HistoryViewModel(this.storageService) : super(HistoryState()) {
    _loadHistory();
  }

  Future<void> _loadHistory() async {
    state = state.copyWith(isLoading: true);
    final history = await storageService.getHistory();
    state = state.copyWith(history: history, isLoading: false);
  }

  Future<void> deleteEntry(int index) async {
    final updatedHistory = List<HistoryEntry>.from(state.history);
    updatedHistory.removeAt(index);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('history', jsonEncode(updatedHistory.map((e) => e.toJson()).toList()));
    state = state.copyWith(history: updatedHistory);
  }
}