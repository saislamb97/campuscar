import 'dart:io';
import 'package:firebase_storage/firebase_storage.dart';
import '../services/firebase_providers.dart';

class StorageRepository {
  Future<String> uploadUserFile({
    required String uid,
    required File file,
    required String filename,
  }) async {
    final ref = storage.ref('user_uploads/$uid/$filename');
    await ref.putFile(file, SettableMetadata(cacheControl: 'public, max-age=3600'));
    return ref.getDownloadURL();
  }
}
