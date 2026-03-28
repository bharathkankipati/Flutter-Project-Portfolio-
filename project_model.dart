/// Model class for portfolio projects
class ProjectModel {
  final String title;
  final String description;
  final List<String> technologies;
  final String? imageUrl;
  final String? githubUrl;
  final String? liveUrl;
  final String category;

  const ProjectModel({
    required this.title,
    required this.description,
    required this.technologies,
    this.imageUrl,
    this.githubUrl,
    this.liveUrl,
    this.category = 'All',
  });
}

/// Model class for skill items
class SkillModel {
  final String name;
  final double proficiency; // 0.0 to 1.0
  final String iconPath;
  final int color;

  const SkillModel({
    required this.name,
    required this.proficiency,
    this.iconPath = '',
    required this.color,
  });
}

/// Model class for social media links
class SocialLink {
  final String name;
  final String url;
  final String icon;

  const SocialLink({
    required this.name,
    required this.url,
    required this.icon,
  });
}
