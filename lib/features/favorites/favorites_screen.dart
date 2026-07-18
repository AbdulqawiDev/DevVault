import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../projects/provider/project_provider.dart';
import '../projects/widgets/project_card.dart';
import '../projects/project_details_screen.dart';
import '../projects/edit_project_screen.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<ProjectProvider>(context);

    final favorites = provider.favoriteProjects;

    return Scaffold(
      appBar: AppBar(title: const Text("Favorites")),

      body:
          favorites.isEmpty
              ? const Center(
                child: Text(
                  "No Favorite Projects",
                  style: TextStyle(fontSize: 20),
                ),
              )
              : ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: favorites.length,
                itemBuilder: (context, index) {
                  final project = favorites[index];

                  return ProjectCard(
                    project: project,

                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder:
                              (_) => ProjectDetailsScreen(project: project),
                        ),
                      );
                    },

                    onDelete: () {
                      provider.deleteProject(project.id);
                    },

                    onFavorite: () {
                      provider.toggleFavorite(project.id);
                    },

                    onEdit: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => EditProjectScreen(project: project),
                        ),
                      );
                    },
                  );
                },
              ),
    );
  }
}
