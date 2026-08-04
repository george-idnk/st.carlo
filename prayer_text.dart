/// نموذج نص صلاة (المسبحة، الأبانا، السلام عليك يا مريم ...)
class PrayerText {
  final String id;
  final String title;
  final String body;
  final String category; // يومية / مناسبات / أعياد
  final int order;

  PrayerText({
    required this.id,
    required this.title,
    required this.body,
    required this.category,
    this.order = 0,
  });

  factory PrayerText.fromMap(String id, Map<String, dynamic> map) {
    return PrayerText(
      id: id,
      title: map['title'] ?? '',
      body: map['body'] ?? '',
      category: map['category'] ?? 'عام',
      order: map['order'] ?? 0,
    );
  }

  Map<String, dynamic> toMap() {
    return {'title': title, 'body': body, 'category': category, 'order': order};
  }
}
