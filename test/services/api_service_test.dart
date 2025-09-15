import 'dart:convert';
import 'package:flutter_test/flutter_test.dart';
import 'package:studynote/services/api_service.dart';

void main() {
  test('Summarize returns non-empty string', () async {
    final service = ApiService();
    final text = utf8.encode('This is a test document.');
    final summary = await service.summarize(text);
    expect(summary, isNotEmpty);
  });
}