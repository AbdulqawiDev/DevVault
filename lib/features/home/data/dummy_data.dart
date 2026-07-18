import '../models/project_model.dart';

class DummyData {
  static final List<ProjectModel> projects = [
    const ProjectModel(
      id: '1',
      title: 'Flutter Portfolio',
      category: 'Flutter',
      description: 'Personal portfolio application',
    ),
    const ProjectModel(
      id: '2',
      title: 'Company Website',
      category: 'Web',
      description: 'Business website project',
    ),
    const ProjectModel(
      id: '3',
      title: 'REST API',
      category: 'Backend',
      description: 'Backend service',
    ),
  ];
}
