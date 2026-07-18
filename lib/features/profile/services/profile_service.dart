import 'dart:io';

import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../core/services/supabase_service.dart';
import '../models/profile_model.dart';

class ProfileService {
  final SupabaseClient _client = SupabaseService.client;

  // جلب بيانات المستخدم
  Future<ProfileModel?> getProfile(String userId) async {
    final response =
        await _client.from('profiles').select().eq('id', userId).maybeSingle();

    if (response == null) {
      return null;
    }

    return ProfileModel.fromJson(response);
  }

  // تحديث الملف الشخصي
  Future<void> updateProfile(ProfileModel profile) async {
    await _client
        .from('profiles')
        .update(profile.toJson())
        .eq('id', profile.id);
  }

  // رفع صورة الملف الشخصي
  Future<String> uploadProfileImage(File image, String userId) async {
    try {
      final path =
          '$userId/profile_${DateTime.now().millisecondsSinceEpoch}.jpg';

      print("START UPLOAD: $path");

      await _client.storage
          .from('profile_images')
          .upload(path, image, fileOptions: const FileOptions(upsert: true));

      print("UPLOAD SUCCESS");

      final url = _client.storage.from('profile_images').getPublicUrl(path);

      print("URL: $url");

      return url;
    } catch (e) {
      print("UPLOAD ERROR: $e");
      rethrow;
    }
  }

  // رفع صورة الغلاف
  Future<String> uploadCoverImage(File image, String userId) async {
    final path = '$userId/cover_${DateTime.now().millisecondsSinceEpoch}.jpg';

    await _client.storage
        .from('covers')
        .upload(path, image, fileOptions: const FileOptions(upsert: true));

    final url = _client.storage.from('covers').getPublicUrl(path);

    return url;
  }
}
