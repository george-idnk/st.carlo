/// قراءات اليوم بحسب الطقس البيزنطي (الروم الملكيين الكاثوليك)
/// قابل للربط لاحقاً بـ API خارجي أو Firestore
class DailyReading {
  final DateTime date;
  final String gospel; // الإنجيل
  final String epistle; // الرسالة
  final String? sundayReading; // قراءات الأحد (اختياري)
  final String graceOfDay; // نعمة اليوم
  final String wisdomOfDay; // حكمة اليوم
  final String shortVerse; // آية قصيرة للصفحة الرئيسية

  DailyReading({
    required this.date,
    required this.gospel,
    required this.epistle,
    this.sundayReading,
    required this.graceOfDay,
    required this.wisdomOfDay,
    required this.shortVerse,
  });

  factory DailyReading.fromMap(Map<String, dynamic> map) {
    return DailyReading(
      date: DateTime.parse(map['date']),
      gospel: map['gospel'] ?? '',
      epistle: map['epistle'] ?? '',
      sundayReading: map['sundayReading'],
      graceOfDay: map['graceOfDay'] ?? '',
      wisdomOfDay: map['wisdomOfDay'] ?? '',
      shortVerse: map['shortVerse'] ?? '',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'date': date.toIso8601String(),
      'gospel': gospel,
      'epistle': epistle,
      'sundayReading': sundayReading,
      'graceOfDay': graceOfDay,
      'wisdomOfDay': wisdomOfDay,
      'shortVerse': shortVerse,
    };
  }

  /// بيانات نائبة (placeholder) لحين ربط مصدر القراءات الرسمي
  factory DailyReading.placeholder(DateTime date) {
    return DailyReading(
      date: date,
      gospel: 'سيتم عرض إنجيل اليوم هنا بعد ربط مصدر القراءات الطقسي.',
      epistle: 'سيتم عرض الرسالة هنا بعد ربط مصدر القراءات الطقسي.',
      graceOfDay: 'اطلب اليوم نعمة السلام الداخلي.',
      wisdomOfDay: '"من ثبت في المحبة يثبت في الله." (١يو ٤: ١٦)',
      shortVerse: '"الرب راعيّ فلا يعوزني شيء." (مز ٢٣: ١)',
    );
  }
}
