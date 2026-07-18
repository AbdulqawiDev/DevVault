import 'package:cloud_firestore/cloud_firestore.dart';

import '../features/projects/project_model.dart';

class FirestoreService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  final String collection = "projects";

  Future<void> addProject(ProjectModel project) async {
    await _firestore.collection(collection).doc(project.id).set({
      "id": project.id,
      "title": project.title,
      "category": project.category,
      "description": project.description,
      "githubUrl": project.githubUrl,
      "websiteUrl": project.websiteUrl,
      "imageUrl": project.imageUrl,
      "isFavorite": project.isFavorite,
      "status": project.status,
      "createdAt": project.createdAt.toIso8601String(),
      "updatedAt": project.updatedAt.toIso8601String(),
      "tags": project.tags,
      "userId": project.userId,
    });
  }

  Future<void> updateProject(ProjectModel project) async {
    await _firestore.collection(collection).doc(project.id).update({
      "userId": project.userId,
      "title": project.title,
      "category": project.category,
      "description": project.description,
      "githubUrl": project.githubUrl,
      "websiteUrl": project.websiteUrl,
      "imageUrl": project.imageUrl,
      "isFavorite": project.isFavorite,
      "status": project.status,
      "updatedAt": project.updatedAt.toIso8601String(),
      "tags": project.tags,
    });
  }

  Future<void> deleteProject(String id) async {
    await _firestore.collection(collection).doc(id).delete();
  }

  Stream<QuerySnapshot<Map<String, dynamic>>> getProjects(String userId) {
    return _firestore
        .collection(collection)
        .where("userId", isEqualTo: userId)
        .snapshots();
  }
}
