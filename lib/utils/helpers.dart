import 'dart:convert';

class Helpers {
  /// ✅ Validates JSON and returns the original string or '{}' on error.
  static String validateJson(String jsonString) {
    try {
      jsonDecode(jsonString);
      return jsonString;
    } catch (e) {
      return '{}'; // Fallback to empty JSON on error
    }
  }

  /// ✅ For display in the UI (e.g., "2025-09-18").
  static String formatDate(DateTime date) {
    return '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';
  }

  /// ✅ For saving to JSON (ISO 8601).
  static String toIsoString(DateTime date) {
    return date.toIso8601String();
  }

  /// ✅ For loading from JSON (ISO 8601).
  static DateTime fromIsoString(String isoString) {
    return DateTime.parse(isoString);
  }
}
