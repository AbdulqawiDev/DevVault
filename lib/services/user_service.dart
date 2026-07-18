import 'package:cloud_firestore/cloud_firestore.dart';

class UserService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // إنشاء مستخدم جديد
  Future<void> createUser({
    required String uid,
    required String name,
    required String email,
  }) async {
    await _firestore.collection("users").doc(uid).set({
      "uid": uid,
      "name": name,
      "email": email,

      "bio": "",
      "github": "",
      "portfolio": "",
      "profileImage": "",

      "createdAt": DateTime.now().toIso8601String(),
    });
  }

  // جلب اسم المستخدم فقط
  Future<String?> getUserName(String uid) async {
    final doc = await _firestore.collection("users").doc(uid).get();

    if (doc.exists) {
      return doc.data()?["name"];
    }

    return null;
  }

  // تحديث بيانات الملف الشخصي
  Future<void> updateUser({
    required String uid,
    required String name,
    required String bio,
    required String github,
    required String portfolio,
    String? photoUrl,
  }) async {
    final data = {
      "name": name,
      "bio": bio,
      "github": github,
      "portfolio": portfolio,
    };

    if (photoUrl != null && photoUrl.isNotEmpty) {
      data["profileImage"] = photoUrl;
    }

    await _firestore
        .collection("users")
        .doc(uid)
        .set(data, SetOptions(merge: true));
  }

  // جلب بيانات المستخدم كاملة
  Future<Map<String, dynamic>?> getUser(String uid) async {
    final snapshot = await _firestore.collection("users").doc(uid).get();

    if (snapshot.exists) {
      return snapshot.data();
    }

    return null;
  }
}
