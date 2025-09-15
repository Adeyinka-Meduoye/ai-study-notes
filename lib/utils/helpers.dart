import 'dart:convert';

class Helpers {
  static String validateJson(String jsonString) {
    try {
      jsonDecode(jsonString);
      return jsonString;
    } catch (e) {
      return '{}'; // Fallback to empty JSON on error
    }
  }

  static String formatDate(DateTime date) {
    return '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';
  }
}