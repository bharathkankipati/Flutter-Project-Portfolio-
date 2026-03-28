import 'package:flutter/material.dart';
import '../utils/portfolio_data.dart';
import '../widgets/common_widgets.dart';
import '../widgets/animated_ui.dart';

/// Skills screen displaying technical skills with animated progress bars
class SkillsScreen extends StatefulWidget {
  const SkillsScreen({super.key});

  @override
  State<SkillsScreen> createState() => _SkillsScreenState();
}

class _SkillsScreenState extends State<SkillsScreen> {
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(milliseconds: 1000), () {
      if (mounted) setState(() => _isLoading = false);
    });
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final screenWidth = MediaQuery.of(context).size.width;
    final isWide = screenWidth > 600;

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
                  title: 'My Skills',
                  subtitle: 'Technologies & tools I work with',
                ),
              ),

              if (_isLoading)
                _buildSkeletonLoader(isWide)
              else ...[
                // ── Skill Icon Grid ─────────────────────────────
                FadeInSlide(
                  delay: const Duration(milliseconds: 200),
                  child: InteractiveCard(
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Tech Stack',
                            style: Theme.of(context)
                                .textTheme
                                .titleLarge
                                ?.copyWith(fontWeight: FontWeight.bold),
                          ),
                          const SizedBox(height: 20),
                          Wrap(
                            spacing: 12,
                            runSpacing: 12,
                            children: PortfolioData.skills.map((skill) {
                              return FloatingWidget(
                                offsetAmount: 3.0,
                                duration: const Duration(seconds: 3),
                                delayMs: 100 * PortfolioData.skills.indexOf(skill),
                                child: _buildSkillChip(
                                  skill.name,
                                  Color(skill.color),
                                  isDark,
                                ),
                              );
                            }).toList(),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 16),

                // ── Progress Bars ───────────────────────────────
                FadeInSlide(
                  delay: const Duration(milliseconds: 300),
                  child: InteractiveCard(
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Proficiency',
                            style: Theme.of(context)
                                .textTheme
                                .titleLarge
                                ?.copyWith(fontWeight: FontWeight.bold),
                          ),
                          const SizedBox(height: 24),
                          ...List.generate(PortfolioData.skills.length, (index) {
                            final skill = PortfolioData.skills[index];
                            return SkillProgressBar(
                              skillName: skill.name,
                              proficiency: skill.proficiency,
                              color: Color(skill.color),
                              animationDelay: index * 100,
                            );
                          }),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 16),

                // ── Skill Categories ────────────────────────────
                FadeInSlide(
                  delay: const Duration(milliseconds: 400),
                  child: InteractiveCard(
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Skill Categories',
                            style: Theme.of(context)
                                .textTheme
                                .titleLarge
                                ?.copyWith(fontWeight: FontWeight.bold),
                          ),
                          const SizedBox(height: 20),
                          _buildCategory(
                            context,
                            Icons.phone_android_rounded,
                            'Mobile Development',
                            'Flutter, Dart, Android',
                            const Color(0xFF02569B),
                            isDark,
                          ),
                          _buildCategory(
                            context,
                            Icons.psychology_rounded,
                            'AI & Machine Learning',
                            'Python, TensorFlow, NLP',
                            const Color(0xFF00BFA6),
                            isDark,
                          ),
                          _buildCategory(
                            context,
                            Icons.storage_rounded,
                            'Backend & Database',
                            'Firebase, MySQL, REST APIs',
                            const Color(0xFFFFCA28),
                            isDark,
                          ),
                          _buildCategory(
                            context,
                            Icons.web_rounded,
                            'Web Development',
                            'HTML, CSS, JavaScript',
                            const Color(0xFFE34F26),
                            isDark,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 40),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSkeletonLoader(bool isWide) {
    return Column(
      children: const [
        SkeletonLoader(width: double.infinity, height: 200, borderRadius: 20),
        SizedBox(height: 16),
        SkeletonLoader(width: double.infinity, height: 350, borderRadius: 20),
        SizedBox(height: 16),
        SkeletonLoader(width: double.infinity, height: 300, borderRadius: 20),
      ],
    );
  }

  /// Builds a skill chip with colored dot
  Widget _buildSkillChip(String name, Color color, bool isDark) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: color.withValues(alpha: isDark ? 0.12 : 0.08),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: color.withValues(alpha: 0.3),
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 8,
            height: 8,
            decoration: BoxDecoration(
              color: color,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: color.withValues(alpha: 0.5),
                  blurRadius: 4,
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Text(
            name,
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: isDark ? Colors.white : Colors.black87,
            ),
          ),
        ],
      ),
    );
  }

  /// Builds a category row
  Widget _buildCategory(
    BuildContext context,
    IconData icon,
    String title,
    String skills,
    Color color,
    bool isDark,
  ) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: color.withValues(alpha: isDark ? 0.08 : 0.05),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: color.withValues(alpha: 0.15),
        ),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: color, size: 22),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: isDark ? Colors.white : Colors.black87,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  skills,
                  style: TextStyle(
                    fontSize: 12,
                    color: isDark ? Colors.white54 : Colors.black45,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
