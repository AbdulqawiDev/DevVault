import 'package:flutter/material.dart';

import '../models/project_model_v2.dart';

class ProjectCardV2 extends StatelessWidget {
  final ProjectModelV2 project;

  const ProjectCardV2({super.key, required this.project});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.all(10),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          if (project.imageUrl != null)
            ClipRRect(
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(12),
              ),

              child: Image.network(
                project.imageUrl!,
                height: 180,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),

          Padding(
            padding: const EdgeInsets.all(12),

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                Text(
                  project.title,

                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 8),

                Text(
                  project.description ?? 'No description',

                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                ),

                const SizedBox(height: 10),

                Wrap(
                  spacing: 6,

                  children:
                      project.technologies
                          .map((tech) => Chip(label: Text(tech)))
                          .toList(),
                ),

                const SizedBox(height: 8),

                Row(
                  children: [
                    const Icon(Icons.visibility, size: 18),

                    const SizedBox(width: 5),

                    Text('${project.views}'),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
