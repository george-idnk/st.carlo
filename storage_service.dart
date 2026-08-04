import 'dart:io';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:uuid/uuid.dart';

/// خدمة رفع الصور إلى Firebase Storage
class StorageService {
  final FirebaseStorage _storage = FirebaseStorage.instance;
  final _uuid = const Uuid();

  Future<String> uploadGalleryImage(File file) async {
    final ref = _storage.ref().child('gallery/${_uuid.v4()}.jpg');
    final task = await ref.putFile(file);
    return task.ref.getDownloadURL();
  }
}
