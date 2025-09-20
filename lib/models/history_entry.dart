import 'summary.dart';
import 'flashcard.dart';
import '../utils/helpers.dart';

class HistoryEntry {
  final String fileName;
  final DateTime uploadDate;
  final Summary summary;
  final List<Flashcard> flashcards;
  final String? downloadUrl;

  HistoryEntry(
    this.fileName,
    this.uploadDate,
    this.summary,
    this.flashcards,
    {this.downloadUrl}
  );

  Map<String, dynamic> toJson() => {
        'fileName': fileName,
        // ✅ Use ISO for storage
        'uploadDate': Helpers.toIsoString(uploadDate),
        'summary': summary.toJson(),
        'flashcards': flashcards.map((f) => f.toJson()).toList(),
        'downloadUrl': downloadUrl,
      };

  factory HistoryEntry.fromJson(Map<String, dynamic> json) => HistoryEntry(
        json['fileName'],
        // ✅ Parse ISO back into DateTime
        Helpers.fromIsoString(json['uploadDate']),
        Summary.fromJson(json['summary']),
        (json['flashcards'] as List)
            .map((f) => Flashcard.fromJson(f))
            .toList(),
            downloadUrl: json['downloadUrl'] as String?,
      );
}
