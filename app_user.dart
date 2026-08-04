/// يمثل المستخدم الإداري (أب الرعية / المسؤول)
/// المؤمنون العاديون يستخدمون التطبيق دون تسجيل دخول إلزامي
class AppUser {
  final String uid;
  final String email;
  final String displayName;
  final bool isAdmin;

  AppUser({
    required this.uid,
    required this.email,
    required this.displayName,
    this.isAdmin = false,
  });

  factory AppUser.fromMap(String uid, Map<String, dynamic> map) {
    return AppUser(
      uid: uid,
      email: map['email'] ?? '',
      displayName: map['displayName'] ?? 'أب الرعية',
      isAdmin: map['isAdmin'] ?? false,
    );
  }

  Map<String, dynamic> toMap() {
    return {'email': email, 'displayName': displayName, 'isAdmin': isAdmin};
  }
}
