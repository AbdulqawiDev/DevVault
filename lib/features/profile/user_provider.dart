import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../../services/user_service.dart';

class UserProvider extends ChangeNotifier {
  final UserService _service = UserService();
  final FirebaseAuth _auth = FirebaseAuth.instance;

  String userName = "";
  String userEmail = "";

  String bio = "";
  String github = "";
  String portfolio = "";
  String profileImage = "";

  Future<void> loadUser() async {
    debugPrint("LOAD USER START");

    final user = _auth.currentUser;

    debugPrint("CURRENT UID: ${user?.uid}");

    if (user == null) {
      debugPrint("NO LOGIN USER");
      return;
    }

    final data = await _service.getUser(user.uid);

    debugPrint("FIRESTORE USER DATA: $data");

    if (data != null) {
      userName = data["name"] ?? "";

      userEmail = data["email"] ?? "";

      bio = data["bio"] ?? "";

      github = data["github"] ?? "";
      profileImage = data['profileImage'] ?? "";
      portfolio = data["portfolio"] ?? "";

      debugPrint("USERNAME: $userName");
      debugPrint("BIO: $bio");
      debugPrint("GITHUB: $github");

      notifyListeners();
    } else {
      debugPrint("NO USER DATA FOUND");
    }
  }
}
