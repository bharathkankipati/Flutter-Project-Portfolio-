import '../models/project_model.dart';

/// Portfolio data constants - customize these with your own information
class PortfolioData {
  // ── Personal Information ──────────────────────────────────────
  static const String name = 'Aravind';
  static const String title = 'Flutter Developer & AI Enthusiast';
  static const String shortBio =
      'Passionate developer crafting beautiful mobile experiences with Flutter and exploring the frontiers of AI/ML.';

  static const String aboutMe = '''
I am a passionate and dedicated software developer with a strong foundation in mobile app development, artificial intelligence, and machine learning. I specialize in building beautiful, high-performance applications using Flutter and Dart.

My journey in software development has been driven by curiosity and a desire to create impactful solutions. I love working on projects that challenge me to think creatively and push the boundaries of what's possible with technology.

When I'm not coding, I enjoy exploring new technologies, contributing to open-source projects, and sharing knowledge with the developer community.
''';

  static const String education = 'B.Tech in Computer Science';
  static const String university = 'Engineering College';
  static const String graduationYear = '2026';

  static const String careerGoal =
      'To become a full-stack developer and AI engineer, building innovative solutions that make a positive impact on people\'s lives.';

  // ── Contact Information ───────────────────────────────────────
  static const String email = 'aravindb847@gmail.com';
  static const String phone = '+91 7013942884';
  static const String location = 'India';
  static const String linkedIn = 'https://www.linkedin.com/in/aravind-b-4b7a9b2a1/';
  static const String github = 'https://github.com/Thalapath23';
  static const String codeTracker = 'https://ct.ofzen.in/student';

  // ── Skills ────────────────────────────────────────────────────
  static const List<SkillModel> skills = [
    SkillModel(
      name: 'Flutter',
      proficiency: 0.90,
      color: 0xFF02569B,
    ),
    SkillModel(
      name: 'Dart',
      proficiency: 0.85,
      color: 0xFF0175C2,
    ),
    SkillModel(
      name: 'Python',
      proficiency: 0.80,
      color: 0xFF3776AB,
    ),
    SkillModel(
      name: 'Java',
      proficiency: 0.75,
      color: 0xFFF89820,
    ),
    SkillModel(
      name: 'AI / ML',
      proficiency: 0.70,
      color: 0xFF00BFA6,
    ),
    SkillModel(
      name: 'Firebase',
      proficiency: 0.80,
      color: 0xFFFFCA28,
    ),
    SkillModel(
      name: 'Git & GitHub',
      proficiency: 0.85,
      color: 0xFFF05032,
    ),
    SkillModel(
      name: 'HTML / CSS',
      proficiency: 0.75,
      color: 0xFFE34F26,
    ),
    SkillModel(
      name: 'SQL / MySQL',
      proficiency: 0.70,
      color: 0xFF4479A1,
    ),
    SkillModel(
      name: 'REST APIs',
      proficiency: 0.80,
      color: 0xFF6C63FF,
    ),
  ];

  // ── Projects ──────────────────────────────────────────────────
  static const List<ProjectModel> projects = [
    ProjectModel(
      title: 'Portfolio App',
      description:
          'A modern and responsive portfolio app built with Flutter featuring smooth animations, dark mode support, and a clean UI.',
      technologies: ['Flutter', 'Dart', 'Material UI'],
      githubUrl: 'https://github.com/aravind/portfolio-app',
      category: 'Mobile',
    ),
    ProjectModel(
      title: 'AI Chatbot',
      description:
          'An intelligent chatbot powered by machine learning that can understand natural language and provide contextual responses.',
      technologies: ['Python', 'TensorFlow', 'NLP', 'Flask'],
      githubUrl: 'https://github.com/aravind/ai-chatbot',
      category: 'AI/ML',
    ),
    ProjectModel(
      title: 'Student Management System',
      description:
          'A comprehensive student management application with authentication, CRUD operations, CGPA calculation, and MySQL integration.',
      technologies: ['Java', 'MySQL', 'JDBC', 'Swing'],
      githubUrl: 'https://github.com/aravind/student-management',
      category: 'Desktop',
    ),
    ProjectModel(
      title: 'E-Commerce App',
      description:
          'A full-featured e-commerce mobile app with product catalog, cart, payment integration, and order tracking.',
      technologies: ['Flutter', 'Firebase', 'Stripe', 'Dart'],
      githubUrl: 'https://github.com/aravind/ecommerce-app',
      category: 'Mobile',
    ),
    ProjectModel(
      title: 'Weather Forecast App',
      description:
          'A beautiful weather app that shows real-time forecasts, hourly and weekly predictions using OpenWeatherMap API.',
      technologies: ['Flutter', 'REST API', 'Dart'],
      githubUrl: 'https://github.com/aravind/weather-app',
      category: 'Mobile',
    ),
    ProjectModel(
      title: 'Movie Review System',
      description:
          'A single-page movie review system with CRUD operations, search, filter by genre, and a modern responsive design.',
      technologies: ['HTML', 'CSS', 'JavaScript'],
      githubUrl: 'https://github.com/aravind/movie-review',
      category: 'Web',
    ),
  ];

  // ── Social Links ──────────────────────────────────────────────
  static const List<SocialLink> socialLinks = [
    SocialLink(
      name: 'LinkedIn',
      url: linkedIn,
      icon: 'linkedin',
    ),
    SocialLink(
      name: 'GitHub',
      url: github,
      icon: 'github',
    ),
    SocialLink(
      name: 'Code Tracker',
      url: codeTracker,
      icon: 'analytics',
    ),
  ];
}
