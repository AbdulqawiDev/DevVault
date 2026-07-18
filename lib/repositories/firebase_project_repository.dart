import 'package:cloud_firestore/cloud_firestore.dart';

import '../features/projects/project_model.dart';
import '../services/firestore_service.dart';

class FirebaseProjectRepository {
  final FirestoreService _service = FirestoreService();

  Future<void> add(ProjectModel project) async {
    await _service.addProject(project);
  }

  Future<void> update(ProjectModel project) async {
    await _service.updateProject(project);
  }

  Future<void> delete(String id) async {
    await _service.deleteProject(id);
  }

  Stream<QuerySnapshot<Map<String, dynamic>>> getUserProjects(String userId) {
    return _service.getProjects(userId);
  }
}
