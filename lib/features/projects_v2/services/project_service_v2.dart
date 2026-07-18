import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../core/services/supabase_service.dart';
import '../models/project_model_v2.dart';

class ProjectServiceV2 {
  final SupabaseClient _client = SupabaseService.client;

  // جلب كل المشاريع

  Future<List<ProjectModelV2>> getProjects() async {
    print("1 - START GET PROJECTS");

    try {
      final response = await Supabase.instance.client
          .from('projects')
          .select('*')
          .limit(10);

      print("2 - RESPONSE RECEIVED");
      print(response);

      return (response as List)
          .map((item) => ProjectModelV2.fromJson(item))
          .toList();
    } catch (e) {
      print("3 - ERROR");
      print(e.toString());

      rethrow;
    }
  }

  // جلب مشاريع مستخدم معين
  Future<List<ProjectModelV2>> getUserProjects(String userId) async {
    final response = await _client
        .from('projects')
        .select()
        .eq('user_id', userId)
        .order('created_at', ascending: false);

    return (response as List)
        .map((item) => ProjectModelV2.fromJson(item))
        .toList();
  }

  // إضافة مشروع جديد
  Future<void> addProject(ProjectModelV2 project) async {
    await _client.from('projects').insert(project.toJson());
  }

  // تعديل مشروع
  Future<void> updateProject(ProjectModelV2 project) async {
    await _client
        .from('projects')
        .update(project.toJson())
        .eq('id', project.id);
  }

  // حذف مشروع
  Future<void> deleteProject(String projectId) async {
    await _client.from('projects').delete().eq('id', projectId);
  }
}
