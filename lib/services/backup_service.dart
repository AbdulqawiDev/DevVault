import 'dart:convert';
import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:path_provider/path_provider.dart';

import '../features/projects/project_model.dart';

class BackupService {
  Future<String?> exportProjects() async {
    final box = Hive.box<ProjectModel>("projects");

    final data =
        box.values
            .map(
              (e) => {
                "id": e.id,
                "title": e.title,
                "category": e.category,
                "description": e.description,
                "githubUrl": e.githubUrl,
                "websiteUrl": e.websiteUrl,
                "imageUrl": e.imageUrl,
                "isFavorite": e.isFavorite,
                "status": e.status,
                "createdAt": e.createdAt.toIso8601String(),
                "updatedAt": e.updatedAt.toIso8601String(),
                "tags": e.tags,
              },
            )
            .toList();

    final directory = await getApplicationDocumentsDirectory();

    final file = File("${directory.path}/devvault_backup.json");

    await file.writeAsString(const JsonEncoder.withIndent("  ").convert(data));

    return file.path;
  }

  Future<FilePickerResult?> pickBackupFile() async {
    return FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ["json"],
    );
  }
}
