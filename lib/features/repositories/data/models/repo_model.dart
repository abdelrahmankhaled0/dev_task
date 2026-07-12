class RepoModel {
  final String name;
  final String? description;
  final String usernameLogin;
  final bool fork;
  final String repoHtmlUrl;
  final String ownerHtmlUrl;

  RepoModel({
    required this.name,
    required this.description,
    required this.usernameLogin,
    required this.fork,
    required this.repoHtmlUrl,
    required this.ownerHtmlUrl,
  });

  factory RepoModel.fromjson(Map<String, dynamic> json) {
    return RepoModel(
      name: json["name"] ?? "",
      description: json["description"],
      usernameLogin: json["owner"]["login"] ?? "",
      fork: json["fork"] ?? false,
      repoHtmlUrl: json["html_url"] ?? "",
      ownerHtmlUrl: json["owner"]["html_url"] ?? "",
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "name": name,
      "description": description,
      "usernameLogin": usernameLogin,
      "fork": fork,
      "repoHtmlUrl": repoHtmlUrl,
      "ownerHtmlUrl": ownerHtmlUrl,
    };
  }
}
