import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../theme/app_theme.dart';
import '../utils/portfolio_data.dart';
import '../widgets/common_widgets.dart';
import '../widgets/animated_ui.dart';

/// Projects screen showing portfolio projects with clickable cards
class ProjectsScreen extends StatefulWidget {
  const ProjectsScreen({super.key});

  @override
  State<ProjectsScreen> createState() => _ProjectsScreenState();
}

class _ProjectsScreenState extends State<ProjectsScreen> {
  String _selectedCategory = 'All';
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(milliseconds: 1000), () {
      if (mounted) setState(() => _isLoading = false);
    });
  }

  List<String> get _categories {
    final cats = PortfolioData.projects.map((p) => p.category).toSet().toList();
    return ['All', ...cats];
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final screenWidth = MediaQuery.of(context).size.width;
    final isWide = screenWidth > 600;

    final filteredProjects = _selectedCategory == 'All'
        ? PortfolioData.projects
        : PortfolioData.projects
            .where((p) => p.category == _selectedCategory)
            .toList();

    return GradientBackground(
      child: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: EdgeInsets.symmetric(
            horizontal: isWide ? 48 : 20,
            vertical: 24,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              FadeInSlide(
                duration: const Duration(milliseconds: 800),
                child: const SectionTitle(
                  title: 'Projects',
                  subtitle: 'Things I\'ve built',
                ),
              ),

              // ── Category Filter ─────────────────────────────
              FadeInSlide(
                delay: const Duration(milliseconds: 200),
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: _categories.map((cat) {
                      final isSelected = _selectedCategory == cat;
                      return Padding(
                        padding: const EdgeInsets.only(right: 10),
                        child: GestureDetector(
                          onTap: () => setState(() => _selectedCategory = cat),
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 300),
                            padding: const EdgeInsets.symmetric(
                              horizontal: 18,
                              vertical: 10,
                            ),
                            decoration: BoxDecoration(
                              gradient: isSelected ? AppColors.accentGradient : null,
                              color: isSelected
                                  ? null
                                  : (isDark
                                      ? Colors.white.withValues(alpha: 0.08)
                                      : Colors.grey.withValues(alpha: 0.12)),
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(
                                color: isSelected
                                    ? Colors.transparent
                                    : (isDark
                                        ? Colors.white.withValues(alpha: 0.15)
                                        : Colors.grey.withValues(alpha: 0.2)),
                              ),
                            ),
                            child: Text(
                              cat,
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                                color: isSelected
                                    ? Colors.white
                                    : (isDark ? Colors.white70 : Colors.black54),
                              ),
                            ),
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ),
              ),
              const SizedBox(height: 20),

              // ── Project Cards or Loader ──────────────────────
              if (_isLoading)
                _buildSkeletonLoader()
              else
                ...List.generate(filteredProjects.length, (index) {
                  final project = filteredProjects[index];
                  return FadeInSlide(
                    delay: Duration(milliseconds: 300 + (index * 150)),
                    child: _buildProjectCard(context, project, isDark, isWide),
                  );
                }),
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSkeletonLoader() {
    return Column(
      children: List.generate(
        3,
        (index) => const Padding(
          padding: EdgeInsets.only(bottom: 16),
          child: SkeletonLoader(width: double.infinity, height: 200, borderRadius: 20),
        ),
      ),
    );
  }

  /// Builds a single project card
  Widget _buildProjectCard(
    BuildContext context,
    dynamic project,
    bool isDark,
    bool isWide,
  ) {
    // Assign a color based on the project category
    final categoryColors = {
      'Mobile': const Color(0xFF02569B),
      'AI/ML': const Color(0xFF00BFA6),
      'Desktop': const Color(0xFFF89820),
      'Web': const Color(0xFFE34F26),
    };
    final accentColor = categoryColors[project.category] ?? AppColors.accent;

    return InteractiveCard(
      margin: const EdgeInsets.only(bottom: 16),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header with category badge
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    project.title,
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                          fontSize: isWide ? 20 : 17,
                        ),
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: accentColor.withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    project.category,
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                      color: accentColor,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),

            // Description
            Text(
              project.description,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    height: 1.6,
                  ),
            ),
            const SizedBox(height: 16),

            // Tech tags
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: (project.technologies as List<String>).map((tech) {
                return Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 5,
                  ),
                  decoration: BoxDecoration(
                    color: isDark
                        ? AppColors.accent.withValues(alpha: 0.1)
                        : AppColors.accent.withValues(alpha: 0.06),
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(
                      color: AppColors.accent.withValues(alpha: 0.2),
                    ),
                  ),
                  child: Text(
                    tech,
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w500,
                      color: isDark ? AppColors.accentLight : AppColors.accent,
                    ),
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: 16),

            // Action buttons
            Row(
              children: [
                if (project.githubUrl != null)
                  _buildActionButton(
                    context,
                    Icons.code_rounded,
                    'View Code',
                    project.githubUrl!,
                    isDark,
                  ),
                if (project.liveUrl != null) ...[
                  const SizedBox(width: 12),
                  _buildActionButton(
                    context,
                    Icons.launch_rounded,
                    'Live Demo',
                    project.liveUrl!,
                    isDark,
                  ),
                ],
              ],
            ),
          ],
        ),
      ),
    );
  }

  /// Builds an action button for project cards
  Widget _buildActionButton(
    BuildContext context,
    IconData icon,
    String label,
    String url,
    bool isDark,
  ) {
    return InkWell(
      onTap: () async {
        final uri = Uri.parse(url);
        if (await canLaunchUrl(uri)) {
          await launchUrl(uri, mode: LaunchMode.externalApplication);
        }
      },
      borderRadius: BorderRadius.circular(10),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          gradient: AppColors.accentGradient,
          borderRadius: BorderRadius.circular(10),
          boxShadow: [
            BoxShadow(
              color: AppColors.accent.withValues(alpha: 0.3),
              blurRadius: 8,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: Colors.white, size: 16),
            const SizedBox(width: 6),
            Text(
              label,
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
