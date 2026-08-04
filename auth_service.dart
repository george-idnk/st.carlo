import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/app_user.dart';

/// خدمة تسجيل الدخول - مخصصة فقط لأب الرعية / المسؤولين
/// المؤمنون لا يحتاجون تسجيل دخول لاستخدام التطبيق
class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  Stream<User?> get authStateChanges => _auth.authStateChanges();
  User? get currentUser => _auth.currentUser;

  Future<AppUser?> signInAdmin({required String email, required String password}) async {
    final credential = await _auth.signInWithEmailAndPassword(email: email, password: password);
    final uid = credential.user?.uid;
    if (uid == null) return null;

    final doc = await _db.collection('admins').doc(uid).get();
    if (!doc.exists || (doc.data()?['isAdmin'] != true)) {
      await _auth.signOut();
      throw FirebaseAuthException(
        code: 'not-admin',
        message: 'هذا الحساب غير مخوّل للدخول إلى لوحة الإدارة',
      );
    }
    return AppUser.fromMap(uid, doc.data()!);
  }

  Future<void> signOut() => _auth.signOut();

  Future<void> sendPasswordReset(String email) =>
      _auth.sendPasswordResetEmail(email: email);
}
