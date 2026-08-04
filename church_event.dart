import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

/// أنواع فعاليات الروزنامة
enum EventType { sundayMass, feastMass, youthMeeting, adoration, retreat, celebration, meeting, other }

extension EventTypeX on EventType {
  String get labelAr {
    switch (this) {
      case EventType.sundayMass:
        return 'قداس الأحد';
      case EventType.feastMass:
        return 'قداس عيد';
      case EventType.youthMeeting:
        return 'لقاء شبيبة';
      case EventType.adoration:
        return 'سجود';
      case EventType.retreat:
        return 'رياضة روحية';
      case EventType.celebration:
        return 'احتفال';
      case EventType.meeting:
        return 'اجتماع';
      case EventType.other:
        return 'نشاط';
    }
  }

  Color get defaultColor {
    switch (this) {
      case EventType.sundayMass:
        return const Color(0xFF0B1F3A);
      case EventType.feastMass:
        return const Color(0xFFC9A227);
      case EventType.youthMeeting:
        return const Color(0xFF6B4226);
      case EventType.adoration:
        return const Color(0xFF7A1F1F);
      case EventType.retreat:
        return const Color(0xFF14315C);
      case EventType.celebration:
        return const Color(0xFFE4C766);
      case EventType.meeting:
        return const Color(0xFF8B5E3C);
      case EventType.other:
        return const Color(0xFF5A5A5A);
    }
  }
}

/// نموذج فعالية / موعد في روزنامة الكنيسة
class ChurchEvent {
  final String id;
  final String title;
  final String? description;
  final DateTime dateTime;
  final EventType type;
  final int colorValue; // يسمح للأب باختيار لون مخصص
  final List<int> reminderMinutesBefore; // 60, 180, 1440 ...
  final String createdBy;

  ChurchEvent({
    required this.id,
    required this.title,
    this.description,
    required this.dateTime,
    required this.type,
    required this.colorValue,
    this.reminderMinutesBefore = const [60],
    required this.createdBy,
  });

  Color get color => Color(colorValue);

  factory ChurchEvent.fromMap(String id, Map<String, dynamic> map) {
    return ChurchEvent(
      id: id,
      title: map['title'] ?? '',
      description: map['description'],
      dateTime: (map['dateTime'] as Timestamp).toDate(),
      type: EventType.values.firstWhere(
        (e) => e.name == map['type'],
        orElse: () => EventType.other,
      ),
      colorValue: map['colorValue'] ?? EventType.other.defaultColor.toARGB32(),
      reminderMinutesBefore: List<int>.from(map['reminderMinutesBefore'] ?? [60]),
      createdBy: map['createdBy'] ?? '',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'description': description,
      'dateTime': Timestamp.fromDate(dateTime),
      'type': type.name,
      'colorValue': colorValue,
      'reminderMinutesBefore': reminderMinutesBefore,
      'createdBy': createdBy,
    };
  }
}
