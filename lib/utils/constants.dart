import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

class AppConstants {
  static const String appName = 'AI Study Notes Generator';
  static const Color primaryColor = Colors.blue;
  static const Color accentColor = Colors.blueAccent;
  static const String aiApiEndpoint = 'https://generativelanguage.googleapis.com/v1beta/models/gemini-1.5-flash:generateContent'; // Replace with real endpoint (e.g., Gemini)
  static String get aiApiKey => dotenv.env['GEMINI_API_KEY'] ?? '';
}
