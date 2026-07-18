import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/project_provider_v2.dart';
import '../widgets/project_card_v2.dart';

class ProjectsScreenV2 extends StatefulWidget {
  const ProjectsScreenV2({super.key});

  @override
  State<ProjectsScreenV2> createState() => _ProjectsScreenV2State();
}

class _ProjectsScreenV2State extends State<ProjectsScreenV2> {
  @override
  void initState() {
    super.initState();

    Future.microtask(() => context.read<ProjectProviderV2>().loadProjects());
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ProjectProviderV2>();

    return Scaffold(
      appBar: AppBar(title: const Text('DevVault Projects')),

      body:
          provider.isLoading
              ? const Center(child: CircularProgressIndicator())
              : ListView.builder(
                itemCount: provider.projects.length,

                itemBuilder: (context, index) {
                  final project = provider.projects[index];

                  return ProjectCardV2(project: project);
                },
              ),
    );
  }
}
