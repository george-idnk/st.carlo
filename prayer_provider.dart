import 'package:flutter/material.dart';
import '../models/prayer_request.dart';
import '../models/prayer_text.dart';
import '../services/firestore_service.dart';

class PrayerProvider extends ChangeNotifier {
  final FirestoreService _service = FirestoreService();

  List<PrayerRequest> _publicRequests = [];
  List<PrayerRequest> get publicRequests => _publicRequests;

  List<PrayerText> _prayerTexts = [];
  List<PrayerText> get prayerTexts => _prayerTexts;

  final Set<String> _prayedLocally = {}; // لإظهار "صليت لأجل هذا" فوراً في الواجهة
  bool hasPrayedFor(String id) => _prayedLocally.contains(id);

  PrayerProvider() {
    try {
      _service.watchPublicPrayerRequests().listen((data) {
        _publicRequests = data;
        notifyListeners();
      }, onError: (_) {});
      _service.watchPrayers().listen((data) {
        _prayerTexts = data;
        notifyListeners();
      }, onError: (_) {});
    } catch (_) {}
  }

  Future<void> submitRequest(PrayerRequest request) => _service.submitPrayerRequest(request);

  Future<void> markPrayed(String id) async {
    if (_prayedLocally.contains(id)) return;
    _prayedLocally.add(id);
    notifyListeners();
    await _service.markAsPrayed(id);
  }
}
