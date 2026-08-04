import 'dart:io';
import 'package:flutter/material.dart';
import '../models/gallery_photo.dart';
import '../services/firestore_service.dart';
import '../services/storage_service.dart';

class GalleryProvider extends ChangeNotifier {
  final FirestoreService _firestore = FirestoreService();
  final StorageService _storage = StorageService();

  List<GalleryPhoto> _photos = [];
  List<GalleryPhoto> get photos => _photos;

  GalleryProvider() {
    try {
      _firestore.watchGallery().listen((data) {
        _photos = data;
        notifyListeners();
      }, onError: (_) {});
    } catch (_) {}
  }

  List<GalleryPhoto> byCategory(GalleryCategory category) =>
      _photos.where((p) => p.category == category).toList();

  Future<void> uploadPhoto({
    required File file,
    required GalleryCategory category,
    String? caption,
    required String uploaderUid,
  }) async {
    final url = await _storage.uploadGalleryImage(file);
    final photo = GalleryPhoto(
      id: '',
      imageUrl: url,
      caption: caption,
      category: category,
      uploadedAt: DateTime.now(),
      uploadedBy: uploaderUid,
    );
    await _firestore.addPhoto(photo);
  }

  Future<void> deletePhoto(String id) => _firestore.deletePhoto(id);
}
