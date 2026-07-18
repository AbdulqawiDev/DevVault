import 'dart:io';

import 'package:flutter/material.dart';

import '../project_model.dart';

class ProjectCard extends StatelessWidget {
  final ProjectModel project;
  final VoidCallback onTap;
  final VoidCallback onFavorite;
  final VoidCallback onDelete;
  final VoidCallback onEdit;

  const ProjectCard({
    super.key,
    required this.project,
    required this.onTap,
    required this.onFavorite,
    required this.onDelete,
    required this.onEdit,
  });

  Color getStatusColor() {
    switch (project.status) {
      case "Completed":
        return Colors.green;

      case "Archived":
        return Colors.grey;

      default:
        return Colors.orange;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 18),
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: onTap,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// الصورة
            Stack(
              children: [
                ClipRRect(
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(20),
                  ),
                  child: project.imageUrl.isEmpty
                      ? Container(
                          height: 210,
                          width: double.infinity,
                          color: Colors.grey.shade200,
                          child: const Center(
                            child: Icon(
                              Icons.image_outlined,
                              size: 70,
                              color: Colors.grey,
                            ),
                          ),
                        )
                      : Image.file(
                          File(project.imageUrl),
                          height: 210,
                          width: double.infinity,
                          fit: BoxFit.cover,
                        ),
                ),

                Positioned(
                  top: 12,
                  right: 12,
                  child: CircleAvatar(
                    backgroundColor: Colors.white,
                    child: IconButton(
                      onPressed: onFavorite,
                      icon: Icon(
                        project.isFavorite
                            ? Icons.favorite
                            : Icons.favorite_border,
                        color: Colors.red,
                      ),
                    ),
                  ),
                ),
              ],
            ),

            Padding(
              padding: const EdgeInsets.all(18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    project.title,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 22,
                    ),
                  ),

                  const SizedBox(height: 10),

                  Text(
                    project.description.isEmpty
                        ? "No description"
                        : project.description,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: Colors.grey.shade700,
                    ),
                  ),

                  const SizedBox(height: 15),

                  Wrap(
                    spacing: 10,
                    runSpacing: 10,
                    children: [
                      Chip(
                        avatar: const Icon(
                          Icons.code,
                          size: 18,
                        ),
                        label: Text(project.category),
                      ),

                      Chip(
                        backgroundColor: getStatusColor().withOpacity(.15),
                        avatar: Icon(
                          Icons.circle,
                          size: 14,
                          color: getStatusColor(),
                        ),
                        label: Text(project.status),
                      ),
                    ],
                  ),

                  const SizedBox(height: 18),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      IconButton(
                        tooltip: "Edit",
                        onPressed: onEdit,
                        icon: const Icon(Icons.edit),
                      ),

                      IconButton(
                        tooltip: "Delete",
                        onPressed: onDelete,
                        icon: const Icon(
                          Icons.delete,
                          color: Colors.red,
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
    );
  }
}