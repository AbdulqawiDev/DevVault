import 'dart:io';

import 'package:flutter/material.dart';

import '../../projects/project_model.dart';

class RecentProjectCard extends StatelessWidget {
  final ProjectModel project;
  final VoidCallback? onTap;

  const RecentProjectCard({super.key, required this.project, this.onTap});

  Color _statusColor() {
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

  IconData _statusIcon() {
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
    return TweenAnimationBuilder<double>(
      duration: const Duration(milliseconds: 400),
      tween: Tween(begin: .95, end: 1),
      curve: Curves.easeOut,
      builder: (context, value, child) {
        return Transform.scale(scale: value, child: child);
      },
      child: Card(
        margin: const EdgeInsets.only(bottom: 18),
        elevation: 5,
        shadowColor: Colors.black12,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        child: InkWell(
          borderRadius: BorderRadius.circular(24),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Row(
              children: [
                Hero(
                  tag: project.title,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(18),
                    child:
                        project.imageUrl.isNotEmpty
                            ? Image.file(
                              File(project.imageUrl),
                              width: 90,
                              height: 90,
                              fit: BoxFit.cover,
                            )
                            : Container(
                              width: 90,
                              height: 90,
                              decoration: BoxDecoration(
                                color: Theme.of(
                                  context,
                                ).colorScheme.primary.withValues(alpha: .08),
                              ),
                              child: Icon(
                                Icons.folder_copy_rounded,
                                size: 42,
                                color: Theme.of(context).colorScheme.primary,
                              ),
                            ),
                  ),
                ),

                const SizedBox(width: 18),

                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        project.title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 8),

                      Row(
                        children: [
                          Icon(
                            Icons.code,
                            size: 16,
                            color: Colors.grey.shade600,
                          ),

                          const SizedBox(width: 6),

                          Expanded(
                            child: Text(
                              project.category,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                color: Colors.grey.shade700,
                                fontSize: 15,
                              ),
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 14),

                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 6,
                            ),
                            decoration: BoxDecoration(
                              color: _statusColor().withValues(alpha: .12),
                              borderRadius: BorderRadius.circular(30),
                            ),
                            child: Row(
                              children: [
                                Icon(
                                  _statusIcon(),
                                  size: 15,
                                  color: _statusColor(),
                                ),

                                const SizedBox(width: 5),

                                Text(
                                  project.status,
                                  style: TextStyle(
                                    color: _statusColor(),
                                    fontWeight: FontWeight.bold,
                                    fontSize: 12,
                                  ),
                                ),
                              ],
                            ),
                          ),

                          const SizedBox(width: 10),

                          if (project.isFavorite)
                            Container(
                              padding: const EdgeInsets.all(6),
                              decoration: BoxDecoration(
                                color: Colors.amber.withValues(alpha: .18),
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(
                                Icons.star,
                                color: Colors.amber,
                                size: 18,
                              ),
                            ),
                        ],
                      ),
                    ],
                  ),
                ),

                Container(
                  width: 42,
                  height: 42,
                  decoration: BoxDecoration(
                    color: Theme.of(
                      context,
                    ).colorScheme.primary.withValues(alpha: .08),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.arrow_forward_ios_rounded,
                    size: 18,
                    color: Theme.of(context).colorScheme.primary,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
