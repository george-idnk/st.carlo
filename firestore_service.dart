import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/church_event.dart';
import '../models/prayer_request.dart';
import '../models/prayer_text.dart';
import '../models/gallery_photo.dart';

/// طبقة الوصول إلى Cloud Firestore
/// كل الشاشات تتعامل مع هذه الخدمة بدل الوصول المباشر لقاعدة البيانات
class FirestoreService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  // ------------------ روزنامة الكنيسة ------------------
  CollectionReference<Map<String, dynamic>> get _eventsRef => _db.collection('events');

  Stream<List<ChurchEvent>> watchEvents({DateTime? from}) {
    Query<Map<String, dynamic>> q = _eventsRef.orderBy('dateTime');
    if (from != null) {
      q = q.where('dateTime', isGreaterThanOrEqualTo: Timestamp.fromDate(from));
    }
    return q.snapshots().map(
          (snap) => snap.docs.map((d) => ChurchEvent.fromMap(d.id, d.data())).toList(),
        );
  }

  Future<void> addEvent(ChurchEvent event) => _eventsRef.add(event.toMap());

  Future<void> updateEvent(ChurchEvent event) => _eventsRef.doc(event.id).update(event.toMap());

  Future<void> deleteEvent(String eventId) => _eventsRef.doc(eventId).delete();

  // ------------------ طلبات الصلاة ------------------
  CollectionReference<Map<String, dynamic>> get _prayerRequestsRef =>
      _db.collection('prayer_requests');

  Stream<List<PrayerRequest>> watchPublicPrayerRequests() {
    return _prayerRequestsRef
        .where('isPublic', isEqualTo: true)
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snap) => snap.docs.map((d) => PrayerRequest.fromMap(d.id, d.data())).toList());
  }

  Future<void> submitPrayerRequest(PrayerRequest request) =>
      _prayerRequestsRef.add(request.toMap());

  Future<void> markAsPrayed(String requestId) {
    return _prayerRequestsRef.doc(requestId).update({'prayedCount': FieldValue.increment(1)});
  }

  // ------------------ الصلوات ------------------
  CollectionReference<Map<String, dynamic>> get _prayersRef => _db.collection('prayers');

  Stream<List<PrayerText>> watchPrayers() {
    return _prayersRef.orderBy('order').snapshots().map(
          (snap) => snap.docs.map((d) => PrayerText.fromMap(d.id, d.data())).toList(),
        );
  }

  Future<void> addPrayer(PrayerText prayer) => _prayersRef.add(prayer.toMap());
  Future<void> updatePrayer(PrayerText prayer) => _prayersRef.doc(prayer.id).update(prayer.toMap());
  Future<void> deletePrayer(String id) => _prayersRef.doc(id).delete();

  // ------------------ معرض الصور ------------------
  CollectionReference<Map<String, dynamic>> get _galleryRef => _db.collection('gallery');

  Stream<List<GalleryPhoto>> watchGallery() {
    return _galleryRef.orderBy('uploadedAt', descending: true).snapshots().map(
          (snap) => snap.docs.map((d) => GalleryPhoto.fromMap(d.id, d.data())).toList(),
        );
  }

  Future<void> addPhoto(GalleryPhoto photo) => _galleryRef.add(photo.toMap());
  Future<void> deletePhoto(String id) => _galleryRef.doc(id).delete();
}
