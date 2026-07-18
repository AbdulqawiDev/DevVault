import 'package:flutter/material.dart';

import '../../projects/project_model.dart';

class HomeProvider extends ChangeNotifier {
  List<ProjectModel> _projects = [];

  List<ProjectModel> get projects => _projects;

  void setProjects(List<ProjectModel> projects) {
    _projects = projects;
    notifyListeners();
  }

  int get totalProjects {
    return _projects.length;
  }

  int get totalFavorites {
    return _projects.where((project) => project.isFavorite).length;
  }

  int get totalCategories {
    return _projects.map((project) => project.category).toSet().length;
  }

  int get completedProjects {
    return _projects.where((project) => project.status == "Completed").length;
  }

  int get inProgressProjects {
    return _projects.where((project) => project.status == "In Progress").length;
  }

  int get archivedProjects {
    return _projects.where((project) => project.status == "Archived").length;
  }
}
