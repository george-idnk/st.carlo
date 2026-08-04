import 'package:flutter/material.dart';
import '../models/church_event.dart';
import '../services/firestore_service.dart';

class EventProvider extends ChangeNotifier {
  final FirestoreService _service = FirestoreService();

  List<ChurchEvent> _events = [];
  List<ChurchEvent> get events => _events;

  EventProvider() {
    // ملاحظة: يتم تجاهل الخطأ بأمان إن لم يكن Firebase مربوطاً بعد،
    // فتبقى القائمة فارغة بدل تعطّل التطبيق (راجع README).
    try {
      _service
          .watchEvents(from: DateTime.now().subtract(const Duration(days: 1)))
          .listen((data) {
        _events = data;
        notifyListeners();
      }, onError: (_) {});
    } catch (_) {}
  }

  ChurchEvent? get nextEvent {
    if (_events.isEmpty) return null;
    final upcoming = _events.where((e) => e.dateTime.isAfter(DateTime.now())).toList();
    if (upcoming.isEmpty) return null;
    upcoming.sort((a, b) => a.dateTime.compareTo(b.dateTime));
    return upcoming.first;
  }

  List<ChurchEvent> eventsForDay(DateTime day) {
    return _events
        .where((e) =>
            e.dateTime.year == day.year && e.dateTime.month == day.month && e.dateTime.day == day.day)
        .toList();
  }

  Future<void> addEvent(ChurchEvent event) => _service.addEvent(event);
  Future<void> updateEvent(ChurchEvent event) => _service.updateEvent(event);
  Future<void> deleteEvent(String id) => _service.deleteEvent(id);
}
