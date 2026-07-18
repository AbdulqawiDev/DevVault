import 'package:hive/hive.dart';

part 'project_model.g.dart';

@HiveType(typeId: 0)
class ProjectModel {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String title;

  @HiveField(2)
  final String category;

  @HiveField(3)
  final String description;

  @HiveField(4)
  final String githubUrl;

  @HiveField(5)
  final String websiteUrl;

  @HiveField(6)
  final String imageUrl;

  @HiveField(7)
  final bool isFavorite;

  // جديد
  @HiveField(8)
  final String status;

  @HiveField(9)
  final DateTime createdAt;

  @HiveField(10)
  final DateTime updatedAt;

  @HiveField(11)
  final List<String> tags;

  @HiveField(12)
  final String userId;

  const ProjectModel({
    required this.id,
    required this.title,
    required this.category,
    required this.description,
    required this.githubUrl,
    required this.websiteUrl,
    this.imageUrl = "",
    this.isFavorite = false,

    this.status = "In Progress",

    required this.createdAt,

    required this.updatedAt,

    this.tags = const [],
    required this.userId,
  });

  ProjectModel copyWith({
    String? id,
    String? title,
    String? category,
    String? description,
    String? githubUrl,
    String? websiteUrl,
    String? imageUrl,
    bool? isFavorite,
    String? status,
    DateTime? createdAt,
    DateTime? updatedAt,
    List<String>? tags,
  }) {
    return ProjectModel(
      id: id ?? this.id,
      title: title ?? this.title,
      category: category ?? this.category,
      description: description ?? this.description,
      githubUrl: githubUrl ?? this.githubUrl,
      websiteUrl: websiteUrl ?? this.websiteUrl,
      imageUrl: imageUrl ?? this.imageUrl,
      isFavorite: isFavorite ?? this.isFavorite,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      tags: tags ?? this.tags,
      userId: userId ?? this.userId,
    );
  }
}
