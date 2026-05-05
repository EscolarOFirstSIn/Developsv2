class UserModel {

  final int id;

  final String username;

  final String email;

  final String? avatarUrl;

  final String? bio;

  final String? location;

  final String? website;

  final String? githubUsername;

  UserModel({

    required this.id,
    required this.username,
    required this.email,
    required this.avatarUrl,
    required this.bio,
    required this.location,
    required this.website,
    required this.githubUsername,
  });

  factory UserModel.fromJson(
    Map<String, dynamic> json,
  ) {

    return UserModel(

      id: json["id"],

      username: json["username"],

      email: json["email"],

      avatarUrl: json["avatar_url"],

      bio: json["bio"],

      location: json["location"],

      website: json["website"],

      githubUsername:
          json["github_username"],
    );
  }
}