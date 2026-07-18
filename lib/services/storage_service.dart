import 'dart:io';
import 'package:supabase_flutter/supabase_flutter.dart';

class StorageService {
  SupabaseClient get _supabase {
    return Supabase.instance.client;
  }

  Future<String> uploadImage({
    required File image,
    required String folder,
  }) async {
    try {
      final fileName = '${DateTime.now().millisecondsSinceEpoch}.jpg';

      final path = fileName;

      print("UPLOAD PATH: $path");

      await _supabase.storage
          .from('profile_images')
          .upload(
            path,
            image,
            fileOptions: const FileOptions(
              upsert: true,
              contentType: 'image/jpeg',
            ),
          );

      final url = _supabase.storage.from('profile_images').getPublicUrl(path);

      return url;
    } catch (e) {
      print("SUPABASE ERROR: $e");

      rethrow;
    }
  }
}
