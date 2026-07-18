class ProfileModel {
  final String id;
  final String? username;
  final String? fullName;
  final String? avatarUrl;
  final String? coverUrl;
  final String? bio;
  final String? jobTitle;
  final String? githubUrl;
  final String? linkedinUrl;
  final String? websiteUrl;
  final DateTime? createdAt;

  ProfileModel({
    required this.id,
    this.username,
    this.fullName,
    this.avatarUrl,
    this.coverUrl,
    this.bio,
    this.jobTitle,
    this.githubUrl,
    this.linkedinUrl,
    this.websiteUrl,
    this.createdAt,
  });

  // تحويل من Supabase إلى Model
  factory ProfileModel.fromJson(Map<String, dynamic> json) {
    return ProfileModel(
      id: json['id'],
      username: json['username'],
      fullName: json['full_name'],
      avatarUrl: json['avatar_url'],
      coverUrl: json['cover_url'],
      bio: json['bio'],
      jobTitle: json['job_title'],
      githubUrl: json['github_url'],
      linkedinUrl: json['linkedin_url'],
      websiteUrl: json['website_url'],
      createdAt:
          json['created_at'] != null
              ? DateTime.parse(json['created_at'])
              : null,
    );
  }

  // تحويل Model إلى Json للحفظ في Supabase
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'username': username,
      'full_name': fullName,
      'avatar_url': avatarUrl,
      'cover_url': coverUrl,
      'bio': bio,
      'job_title': jobTitle,
      'github_url': githubUrl,
      'linkedin_url': linkedinUrl,
      'website_url': websiteUrl,
      'created_at': createdAt?.toIso8601String(),
    };
  }
}
