import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';

import '../project_model.dart';
import '../../../repositories/firebase_project_repository.dart';
import 'package:firebase_auth/firebase_auth.dart';

class ProjectProvider extends ChangeNotifier {
  final Box<ProjectModel> _box = Hive.box<ProjectModel>("projects");

  final FirebaseProjectRepository _repository = FirebaseProjectRepository();
  final FirebaseAuth _auth = FirebaseAuth.instance;

  String _search = "";

  String _statusFilter = "All";

  List<ProjectModel> get _projects {
    final user = _auth.currentUser;

    if (user == null) {
      return [];
    }

    return _box.values.where((project) => project.userId == user.uid).toList();
  }

  List<ProjectModel> get projects {
    List<ProjectModel> filtered = _projects;

    // البحث
    if (_search.isNotEmpty) {
      filtered =
          filtered.where((project) {
            return project.title.toLowerCase().contains(
                  _search.toLowerCase(),
                ) ||
                project.category.toLowerCase().contains(_search.toLowerCase());
          }).toList();
    }

    // الفلترة حسب الحالة
    if (_statusFilter != "All") {
      filtered =
          filtered.where((project) {
            return project.status == _statusFilter;
          }).toList();
    }

    return filtered;
  }

  List<ProjectModel> get favoriteProjects {
    return _projects.where((project) => project.isFavorite).toList();
  }

  String get statusFilter => _statusFilter;

  void search(String value) {
    _search = value;
    notifyListeners();
  }

  void filterByStatus(String status) {
    _statusFilter = status;
    notifyListeners();
  }

  Future<void> addProject(ProjectModel project) async {
    await _box.put(project.id, project);

    try {
      await _repository.add(project);
    } catch (e, stackTrace) {
      print("========== FIREBASE ERROR ==========");
      print(e);
      print(stackTrace);
      rethrow;
    }
    notifyListeners();
  }

  Future<void> updateProject(ProjectModel project) async {
    await _box.put(project.id, project);

    try {
      await _repository.update(project);
    } catch (e) {
      debugPrint("Firebase Update Error: $e");
    }

    notifyListeners();
  }

  Future<void> deleteProject(String id) async {
    await _box.delete(id);

    try {
      await _repository.delete(id);
    } catch (e) {
      debugPrint("Firebase Delete Error: $e");
    }

    notifyListeners();
  }

  Future<void> toggleFavorite(String id) async {
    final project = _box.get(id);

    if (project == null) return;

    final updated = project.copyWith(
      isFavorite: !project.isFavorite,
      updatedAt: DateTime.now(),
    );

    await _box.put(id, updated);

    try {
      await _repository.update(updated);
    } catch (e) {
      debugPrint("Firebase Favorite Error: $e");
    }

    notifyListeners();
  }

  int get totalProjects => _projects.length;

  int get totalFavorites => favoriteProjects.length;

  int get totalCategories => _projects.map((e) => e.category).toSet().length;

  Future<void> syncProjects() async {
    debugPrint("SYNC STARTED");

    final user = _auth.currentUser;

    debugPrint("SYNC USER: ${user?.uid}");

    if (user == null) {
      debugPrint("NO USER LOGIN");
      return;
    }

    try {
      final snapshot = await _repository.getUserProjects(user.uid).first;

      debugPrint("FIRESTORE COUNT: ${snapshot.docs.length}");

      for (var doc in snapshot.docs) {
        final data = doc.data();

        debugPrint("PROJECT NAME: ${data["title"]}");

        final project = ProjectModel(
          id: data["id"],
          userId: data["userId"],
          title: data["title"],
          category: data["category"],
          description: data["description"] ?? "",
          githubUrl: data["githubUrl"] ?? "",
          websiteUrl: data["websiteUrl"] ?? "",
          imageUrl: data["imageUrl"] ?? "",
          isFavorite: data["isFavorite"] ?? false,
          status: data["status"] ?? "In Progress",
          createdAt: DateTime.parse(data["createdAt"]),
          updatedAt: DateTime.parse(data["updatedAt"]),
          tags: List<String>.from(data["tags"] ?? []),
        );

        await _box.put(project.id, project);
      }

      final userProjects =
          _box.values.where((project) => project.userId == user.uid).length;

      debugPrint("USER HIVE PROJECTS: $userProjects");

      notifyListeners();
    } catch (e, stackTrace) {
      debugPrint("SYNC PROJECTS ERROR: $e");

      debugPrint(stackTrace.toString());
    }
  }
}
