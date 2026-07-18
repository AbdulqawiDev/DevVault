import 'package:supabase_flutter/supabase_flutter.dart';

class SupabaseService {
  static final SupabaseClient client = Supabase.instance.client;

  // المستخدم الحالي
  static User? get currentUser {
    return client.auth.currentUser;
  }

  // الوصول للجداول
  static SupabaseQueryBuilder table(String name) {
    return client.from(name);
  }

  // الوصول إلى Storage Bucket
  static StorageFileApi storage(String bucket) {
    return client.storage.from(bucket);
  }
}
