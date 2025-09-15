class Flashcard {
  final String question;
  final String answer;
  final bool isMastered;

  Flashcard(this.question, this.answer, {this.isMastered = false});

  Map<String, dynamic> toJson() => {
    'question': question,
    'answer': answer,
    'isMastered': isMastered,
  };

  factory Flashcard.fromJson(Map<String, dynamic> json) => Flashcard(
    json['question'],
    json['answer'],
    isMastered: json['isMastered'] ?? false,
  );
}