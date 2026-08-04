import 'package:cloud_firestore/cloud_firestore.dart';

enum GalleryCategory { mass, activities, youth, celebrations, trips }

extension GalleryCategoryX on GalleryCategory {
  String get labelAr {
    switch (this) {
      case GalleryCategory.mass:
        return 'القداديس';
      case GalleryCategory.activities:
        return 'النشاطات';
      case GalleryCategory.youth:
        return 'الشبيبة';
      case GalleryCategory.celebrations:
        return 'الاحتفالات';
      case GalleryCategory.trips:
        return 'الرحلات';
    }
  }
}

class GalleryPhoto {
  final String id;
  final String imageUrl;
  final String? caption;
  final GalleryCategory category;
  final DateTime uploadedAt;
  final String uploadedBy;

  GalleryPhoto({
    required this.id,
    required this.imageUrl,
    this.caption,
    required this.category,
    required this.uploadedAt,
    required this.uploadedBy,
  });

  factory GalleryPhoto.fromMap(String id, Map<String, dynamic> map) {
    return GalleryPhoto(
      id: id,
      imageUrl: map['imageUrl'] ?? '',
      caption: map['caption'],
      category: GalleryCategory.values.firstWhere(
        (c) => c.name == map['category'],
        orElse: () => GalleryCategory.activities,
      ),
      uploadedAt: (map['uploadedAt'] as Timestamp).toDate(),
      uploadedBy: map['uploadedBy'] ?? '',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'imageUrl': imageUrl,
      'caption': caption,
      'category': category.name,
      'uploadedAt': Timestamp.fromDate(uploadedAt),
      'uploadedBy': uploadedBy,
    };
  }
}
