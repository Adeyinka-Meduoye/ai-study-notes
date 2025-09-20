import 'dart:typed_data';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:firebase_analytics/firebase_analytics.dart';

class FirebaseService {
  final FirebaseStorage _storage = FirebaseStorage.instance;
  final FirebaseAnalytics _analytics = FirebaseAnalytics.instance;

  Future<String> uploadFile(Uint8List fileBytes, String fileName, String userId) async {
    try {
      final ref = _storage.ref().child('uploads/$userId/$fileName');
      final uploadTask = ref.putData(fileBytes);
      final snapshot = await uploadTask;
      final downloadUrl = await snapshot.ref.getDownloadURL();
      await _analytics.logEvent(name: 'file_uploaded', parameters: {'file_type': fileName.split('.').last});
      return downloadUrl;
    } catch (e) {
      throw Exception('File upload failed: $e');
    }
  }

  Future<void> logEvent(String name, {Map<String, Object>? parameters}) async {
    await _analytics.logEvent(name: name, parameters: parameters);
  }
}