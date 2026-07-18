import 'dart:io';

import 'package:flutter/material.dart';

import '../project_model.dart';

class ProjectCard extends StatelessWidget {
  final ProjectModel project;
  final VoidCallback onDelete;
  final VoidCallback onTap;
  final VoidCallback onFavorite;
  final VoidCallback onEdit;

  const ProjectCard({
    super.key,
    required this.project,
    required this.onDelete,
    required this.onTap,
    required this.onFavorite,
    required this.onEdit,
  });

  Color getStatusColor() {
    switch (project.status) {
      case "Completed":
        return Colors.green;
      case "In Progress":
        return Colors.orange;
      case "Archived":
        return Colors.grey;
      default:
        return Colors.blue;
    }
  }

  IconData getStatusIcon() {
    switch (project.status) {
      case "Completed":
        return Icons.check_circle;
      case "In Progress":
        return Icons.autorenew;
      case "Archived":
        return Icons.archive;
      default:
        return Icons.folder;
    }
  }

  @override
  Widget build(BuildContext context) {
    final primary = Theme.of(context).colorScheme.primary;

    return TweenAnimationBuilder<double>(
      duration: const Duration(milliseconds: 450),
      tween: Tween(begin: .95, end: 1),
      curve: Curves.easeOut,
      builder: (context, value, child) {
        return Transform.scale(scale: value, child: child);
      },
      child: Card(
        margin: const EdgeInsets.only(bottom: 22),
        elevation: 5,
        shadowColor: Colors.black12,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(26)),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          borderRadius: BorderRadius.circular(26),
          onTap: onTap,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Hero(
                tag: project.id,
                child: Stack(
                  children: [
                    project.imageUrl.isEmpty
                        ? Container(
                          height: 220,
                          width: double.infinity,
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [
                                primary.withValues(alpha: .08),
                                primary.withValues(alpha: .18),
                              ],
                            ),
                          ),
                          child: Icon(
                            Icons.folder_copy_rounded,
                            size: 70,
                            color: primary,
                          ),
                        )
                        : Image.file(
                          File(project.imageUrl),
                          width: double.infinity,
                          height: 220,
                          fit: BoxFit.cover,
                        ),

                    Positioned(
                      left: 15,
                      top: 15,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 7,
                        ),
                        decoration: BoxDecoration(
                          color: getStatusColor(),
                          borderRadius: BorderRadius.circular(30),
                        ),
                        child: Row(
                          children: [
                            Icon(
                              getStatusIcon(),
                              size: 15,
                              color: Colors.white,
                            ),
                            const SizedBox(width: 5),
                            Text(
                              project.status,
                              style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                    Positioned(
                      top: 15,
                      right: 15,
                      child: Material(
                        color: Colors.white,
                        shape: const CircleBorder(),
                        elevation: 3,
                        child: IconButton(
                          onPressed: onFavorite,
                          icon: AnimatedSwitcher(
                            duration: const Duration(milliseconds: 250),
                            child: Icon(
                              project.isFavorite
                                  ? Icons.star
                                  : Icons.star_border,
                              key: ValueKey(project.isFavorite),
                              color: Colors.amber,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              Padding(
                padding: const EdgeInsets.all(18),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      project.title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 23,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 12),

                    Row(
                      children: [
                        Icon(Icons.code, color: primary, size: 18),
                        const SizedBox(width: 6),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 7,
                          ),
                          decoration: BoxDecoration(
                            color: primary.withValues(alpha: .08),
                            borderRadius: BorderRadius.circular(30),
                          ),
                          child: Text(
                            project.category,
                            style: TextStyle(
                              color: primary,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 16),

                    Text(
                      project.description.isEmpty
                          ? "No description available."
                          : project.description,
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: Colors.grey.shade700,
                        height: 1.6,
                        fontSize: 15,
                      ),
                    ),

                    const SizedBox(height: 18),

                    Row(
                      children: [
                        const Icon(
                          Icons.calendar_month,
                          size: 18,
                          color: Colors.grey,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          project.createdAt.toString().split(" ").first,
                          style: const TextStyle(
                            color: Colors.grey,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        const Spacer(),
                        if (project.isFavorite)
                          const Icon(
                            Icons.workspace_premium,
                            color: Colors.amber,
                          ),
                      ],
                    ),

                    const SizedBox(height: 22),

                    Row(
                      children: [
                        Expanded(
                          child: FilledButton.icon(
                            style: FilledButton.styleFrom(
                              backgroundColor: primary,
                            ),
                            onPressed: onEdit,
                            icon: const Icon(Icons.edit),
                            label: const Text("Edit"),
                          ),
                        ),

                        const SizedBox(width: 12),

                        Expanded(
                          child: FilledButton.icon(
                            style: FilledButton.styleFrom(
                              backgroundColor: Colors.red,
                            ),
                            onPressed: onDelete,
                            icon: const Icon(Icons.delete_outline),
                            label: const Text("Delete"),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
