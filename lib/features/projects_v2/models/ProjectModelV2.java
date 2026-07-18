class ProjectModelV2 {
  final String id;
  final String userId;
  final String title;
  final String? description;
  final String? imageUrl;
  final String? category;
  final List<String> technologies;
  final String? githubUrl;
  final String? demoUrl;
  final int views;
  final DateTime? createdAt;


  ProjectModelV2({
    required this.id,
    required this.userId,
    required this.title,
    this.description,
    this.imageUrl,
    this.category,
    this.technologies = const [],
    this.githubUrl,
    this.demoUrl,
    this.views = 0,
    this.createdAt,
  });



  factory ProjectModelV2.fromJson(
    Map<String, dynamic> json,
  ) {

    return ProjectModelV2(
      id: json['id'],
      userId: json['user_id'],
      title: json['title'],

      description:
          json['description'],

      imageUrl:
          json['image_url'],

      category:
          json['category'],

      technologies:
          json['technologies'] != null
              ? List<String>.from(
                  json['technologies'],
                )
              : [],

      githubUrl:
          json['github_url'],

      demoUrl:
          json['demo_url'],

      views:
          json['views'] ?? 0,

      createdAt:
          json['created_at'] != null
              ? DateTime.parse(
                  json['created_at'],
                )
              : null,
    );
  }



  Map<String, dynamic> toJson() {

    return {

      'id': id,

      'user_id': userId,

      'title': title,

      'description': description,

      'image_url': imageUrl,

      'category': category,

      'technologies': technologies,

      'github_url': githubUrl,

      'demo_url': demoUrl,

      'views': views,

      'created_at':
          createdAt?.toIso8601String(),

    };
  }
}