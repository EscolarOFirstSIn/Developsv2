class ProjectModel {

  final int id;

  final String title;

  final String? description;

  final String githubUrl;

  final String? demoUrl;

  final int stars;

  final int forks;

  ProjectModel({

    required this.id,
    required this.title,
    required this.description,
    required this.githubUrl,
    required this.demoUrl,
    required this.stars,
    required this.forks,
  });

  factory ProjectModel.fromJson(
    Map<String, dynamic> json,
  ) {

    return ProjectModel(

      id: json["id"],

      title: json["title"],

      description: json["description"],

      githubUrl: json["github_url"],

      demoUrl: json["demo_url"],

      stars: json["stars"],

      forks: json["forks"],
    );
  }
}