import 'package:flutter/material.dart';

import '../models/project_model_v2.dart';
import '../services/project_service_v2.dart';

class ProjectProviderV2 extends ChangeNotifier {
  final ProjectServiceV2 _service = ProjectServiceV2();

  List<ProjectModelV2> _projects = [];

  List<ProjectModelV2> get projects => _projects;

  bool _isLoading = false;

  bool get isLoading => _isLoading;

  // جلب المشاريع
  Future<void> loadProjects() async {
    print("LOAD PROJECTS START");

    _isLoading = true;
    notifyListeners();

    _projects = await _service.getProjects();

    print("PROJECT COUNT: ${_projects.length}");

    _isLoading = false;
    notifyListeners();
  }

  // جلب مشاريع المستخدم
  Future<void> loadUserProjects(String userId) async {
    _isLoading = true;
    notifyListeners();

    _projects = await _service.getUserProjects(userId);

    _isLoading = false;
    notifyListeners();
  }

  // إضافة مشروع
  Future<void> addProject(ProjectModelV2 project) async {
    await _service.addProject(project);

    _projects.insert(0, project);

    notifyListeners();
  }

  // حذف مشروع
  Future<void> deleteProject(String id) async {
    await _service.deleteProject(id);

    _projects.removeWhere((project) => project.id == id);

    notifyListeners();
  }
}
