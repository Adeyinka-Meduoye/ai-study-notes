import 'dart:typed_data';
import 'package:http/http.dart' as http;
import 'dart:convert';
import '../utils/constants.dart';
import '../models/flashcard.dart';

class ApiService {
  final http.Client client;

  ApiService({http.Client? client}) : client = client ?? http.Client();

  Future<String> summarize(Uint8List fileBytes) async {
    try {
      final textContent = utf8.decode(fileBytes, allowMalformed: true);
      if (textContent.isEmpty) {
        throw Exception('No content to summarize. Please select a file with text.');
        
      }

      final response = await client.post(
        Uri.parse('${AppConstants.aiApiEndpoint}?key=${AppConstants.aiApiKey}'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'contents': [
            {
              'parts': [
                {
                  'text': 'Summarize the following content in 100-200 words: $textContent'
                }
              ]
            }
          ]
        }),
      );

      if (response.statusCode == 200) {
        final json = jsonDecode(response.body);
        return json['candidates'][0]['content']['parts'][0]['text'] ?? 'No summary generated';
      } else {
        throw Exception('API request failed: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Summarization failed: $e');
    }
    // ❌ remove client.close()
  }

  Future<List<Flashcard>> generateFlashcards(String summary) async {
    try {
      if (summary.isEmpty) {
        return [
          Flashcard('What is the main topic?', 'The main topic is AI summarization.'),
          Flashcard('Key takeaway?', 'AI helps with study efficiency.'),
        ];
      }

      final response = await client.post(
        Uri.parse('${AppConstants.aiApiEndpoint}?key=${AppConstants.aiApiKey}'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'contents': [
            {
              'parts': [
                {
                  'text': 'Generate 3-5 question-answer pairs (flashcards) based on this summary: $summary. Format each pair as a JSON object with "question" and "answer" fields.'
                }
              ]
            }
          ]
        }),
      );

      if (response.statusCode == 200) {
        final json = jsonDecode(response.body);
        final text = json['candidates'][0]['content']['parts'][0]['text'];
        try {
          final List<dynamic> flashcardJson = jsonDecode(text);
          return flashcardJson.map((item) => Flashcard(item['question'], item['answer'])).toList();
        } catch (e) {
          // Fallback if JSON parse fails
          return [
            Flashcard('What is the main topic?', 'The main topic is AI summarization.'),
            Flashcard('Key takeaway?', 'AI helps with study efficiency.'),
          ];
        }
      } else {
        throw Exception('API request failed: ${response.statusCode}');
      }
    } catch (e) {
      // Fallback to placeholder flashcards
      return [
        Flashcard('What is the main topic?', 'The main topic is AI summarization.'),
        Flashcard('Key takeaway?', 'AI helps with study efficiency.'),
      ];
    }
    // ❌ remove client.close()
  }
}
