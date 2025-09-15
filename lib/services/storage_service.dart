import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import '../models/summary.dart';
import '../models/flashcard.dart';
import '../models/history_entry.dart';
import '../utils/helpers.dart';

class StorageService {
  Future<void> saveSummary(Summary summary) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('latest_summary', jsonEncode(summary.toJson()));
  }

  Future<void> saveFlashcards(List<Flashcard> flashcards) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('latest_flashcards', jsonEncode(flashcards.map((f) => f.toJson()).toList()));
  }

  Future<Summary?> getSummary() async {
    final prefs = await SharedPreferences.getInstance();
    final jsonString = prefs.getString('latest_summary');
    if (jsonString == null) return null;
    return Summary.fromJson(jsonDecode(Helpers.validateJson(jsonString)));
  }

  Future<List<Flashcard>> getFlashcards() async {
    final prefs = await SharedPreferences.getInstance();
    final jsonString = prefs.getString('latest_flashcards');
    if (jsonString == null) return [];
    final List<dynamic> decoded = jsonDecode(Helpers.validateJson(jsonString));
    return decoded.map((json) => Flashcard.fromJson(json)).toList();
  }

  Future<void> saveHistory(HistoryEntry entry) async {
    final prefs = await SharedPreferences.getInstance();
    final currentHistory = await getHistory();
    final updatedHistory = [entry, ...currentHistory].take(50).toList(); // Limit to 50 entries
    await prefs.setString('history', jsonEncode(updatedHistory.map((e) => e.toJson()).toList()));
  }

  Future<List<HistoryEntry>> getHistory() async {
    final prefs = await SharedPreferences.getInstance();
    final jsonString = prefs.getString('history');
    if (jsonString == null) return [];
    final List<dynamic> decoded = jsonDecode(Helpers.validateJson(jsonString));
    return decoded.map((json) => HistoryEntry.fromJson(json)).toList();
  }
}