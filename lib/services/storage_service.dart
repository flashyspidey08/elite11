import 'package:firebase_storage/firebase_storage.dart';

class StorageService {
  final FirebaseStorage _firebaseStorage = FirebaseStorage.instance;

  Future<String> uploadVideo(String filePath, String fileName) async {
    try {
      final file = filePath;
      final ref = _firebaseStorage.ref().child('videos/$fileName');
      await ref.putFile(File(filePath) as File);
      final url = await ref.getDownloadURL();
      return url;
    } catch (e) {
      throw Exception('Failed to upload video: $e');
    }
  }

  Future<String> getVideoUrl(String path) async {
    try {
      final ref = _firebaseStorage.ref(path);
      return await ref.getDownloadURL();
    } catch (e) {
      throw Exception('Failed to get video URL: $e');
    }
  }
}
