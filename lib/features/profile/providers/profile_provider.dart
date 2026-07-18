import 'package:flutter/material.dart';

import '../models/profile_model.dart';
import '../services/profile_service.dart';

class ProfileProvider extends ChangeNotifier {
  final ProfileService _service = ProfileService();

  ProfileModel? _profile;

  ProfileModel? get profile => _profile;

  bool _isLoading = false;

  bool get isLoading => _isLoading;

  // جلب الملف الشخصي
  Future<void> loadProfile(String userId) async {
    _isLoading = true;
    notifyListeners();

    _profile = await _service.getProfile(userId);

    _isLoading = false;
    notifyListeners();
  }

  // تحديث البيانات
  Future<void> updateProfile(ProfileModel profile) async {
    await _service.updateProfile(profile);

    _profile = profile;

    notifyListeners();
  }

  // تحديث صورة المستخدم
  Future<void> updateAvatar(String userId, dynamic image) async {
    final url = await _service.uploadProfileImage(image, userId);

    if (_profile != null) {
      _profile = ProfileModel(
        id: _profile!.id,
        username: _profile!.username,
        fullName: _profile!.fullName,
        avatarUrl: url,
        coverUrl: _profile!.coverUrl,
        bio: _profile!.bio,
        jobTitle: _profile!.jobTitle,
        githubUrl: _profile!.githubUrl,
        linkedinUrl: _profile!.linkedinUrl,
        websiteUrl: _profile!.websiteUrl,
        createdAt: _profile!.createdAt,
      );

      notifyListeners();
    }
  }
}
