class Summary {
  final String content;

  Summary(this.content);

  Map<String, dynamic> toJson() => {'content': content};
  factory Summary.fromJson(Map<String, dynamic> json) => Summary(json['content']);
}