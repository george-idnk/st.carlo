import 'package:cloud_firestore/cloud_firestore.dart';

/// نموذج طلب صلاة
class PrayerRequest {
  final String id;
  final String text;
  final bool isPublic; // true = يظهر للمؤمنين، false = للأب فقط
  final DateTime createdAt;
  final int prayedCount; // عدد من ضغط "صليت لأجل هذا الطلب" (لا يعرض تنافسياً في الواجهة)
  final String submitterUid; // لتفادي التكرار وعرض "أنت صليت بالفعل"

  PrayerRequest({
    required this.id,
    required this.text,
    required this.isPublic,
    required this.createdAt,
    this.prayedCount = 0,
    required this.submitterUid,
  });

  factory PrayerRequest.fromMap(String id, Map<String, dynamic> map) {
    return PrayerRequest(
      id: id,
      text: map['text'] ?? '',
      isPublic: map['isPublic'] ?? false,
      createdAt: (map['createdAt'] as Timestamp).toDate(),
      prayedCount: map['prayedCount'] ?? 0,
      submitterUid: map['submitterUid'] ?? '',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'text': text,
      'isPublic': isPublic,
      'createdAt': Timestamp.fromDate(createdAt),
      'prayedCount': prayedCount,
      'submitterUid': submitterUid,
    };
  }
}
