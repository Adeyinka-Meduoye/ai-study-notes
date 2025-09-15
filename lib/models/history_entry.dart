import 'summary.dart';
import 'flashcard.dart';
import '../utils/helpers.dart';

class HistoryEntry {
  final String fileName;
  final DateTime uploadDate;
  final Summary summary;
  final List<Flashcard> flashcards;

  HistoryEntry(this.fileName, this.uploadDate, this.summary, this.flashcards);

  Map<String, dynamic> toJson() => {
    'fileName': fileName,
    'uploadDate': Helpers.formatDate(uploadDate),
    'summary': summary.toJson(),
    'flashcards': flashcards.map((f) => f.toJson()).toList(),
  };

  factory HistoryEntry.fromJson(Map<String, dynamic> json) => HistoryEntry(
    json['fileName'],
    DateTime.parse(json['uploadDate']),
    Summary.fromJson(json['summary']),
    (json['flashcards'] as List).map((f) => Flashcard.fromJson(f)).toList(),
  );
}