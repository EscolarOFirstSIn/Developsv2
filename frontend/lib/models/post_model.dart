class PostModel {

  final int id;

  final int userId;

  final String username;

  final String? avatarUrl;

  final String? content;

  final int? projectId;

  final String? projectTitle;

  final String createdAt;

  PostModel({

    required this.id,
    required this.userId,
    required this.username,
    required this.avatarUrl,
    required this.content,
    required this.projectId,
    required this.projectTitle,
    required this.createdAt,
  });

  factory PostModel.fromJson(
    Map<String, dynamic> json,
  ) {

    return PostModel(

      id: json["id"],

      userId: json["user_id"],

      username: json["username"],

      avatarUrl: json["avatar_url"],

      content: json["content"],

      projectId: json["project_id"],

      projectTitle: json["project_title"],

      createdAt: json["created_at"],
    );
  }
}