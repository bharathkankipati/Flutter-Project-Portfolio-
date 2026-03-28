import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../utils/portfolio_data.dart';
import '../widgets/common_widgets.dart';
import '../widgets/animated_ui.dart';

/// About Me screen with personal info, education, and career goals
class AboutScreen extends StatefulWidget {
  const AboutScreen({super.key});

  @override
  State<AboutScreen> createState() => _AboutScreenState();
}

class _AboutScreenState extends State<AboutScreen> {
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
                  title: 'About Me',
                  subtitle: 'Get to know me better',
                ),
              ),

              if (_isLoading)
                _buildSkeletonLoader()
              else ...[
                // ── Personal Info Card ─────────────────────────
                FadeInSlide(
                  delay: const Duration(milliseconds: 200),
                  child: InteractiveCard(
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.all(10),
                                decoration: BoxDecoration(
                                  gradient: AppColors.accentGradient,
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: const Icon(
                                  Icons.person_rounded,
                                  color: Colors.white,
                                  size: 24,
                                ),
                              ),
                              const SizedBox(width: 14),
                              Text(
                                'Who Am I?',
                                style: Theme.of(context)
                                    .textTheme
                                    .titleLarge
                                    ?.copyWith(
                                      fontWeight: FontWeight.bold,
                                    ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 16),
                          Text(
                            PortfolioData.aboutMe,
                            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                                  height: 1.8,
                                  fontSize: isWide ? 16 : 14,
                                ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 16),

                // ── Education Card ─────────────────────────────
                FadeInSlide(
                  delay: const Duration(milliseconds: 300),
                  child: InteractiveCard(
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.all(10),
                                decoration: BoxDecoration(
                                  color: const Color(0xFF00BFA6).withValues(alpha: 0.15),
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: const Icon(
                                  Icons.school_rounded,
                                  color: Color(0xFF00BFA6),
                                  size: 24,
                                ),
                              ),
                              const SizedBox(width: 14),
                              Text(
                                'Education',
                                style: Theme.of(context)
                                    .textTheme
                                    .titleLarge
                                    ?.copyWith(fontWeight: FontWeight.bold),
                              ),
                            ],
                          ),
                          const SizedBox(height: 20),
                          _buildInfoRow(
                            context,
                            Icons.book_rounded,
                            'Degree',
                            PortfolioData.education,
                            isDark,
                          ),
                          _buildInfoRow(
                            context,
                            Icons.account_balance_rounded,
                            'Institution',
                            PortfolioData.university,
                            isDark,
                          ),
                          _buildInfoRow(
                            context,
                            Icons.calendar_today_rounded,
                            'Graduation',
                            PortfolioData.graduationYear,
                            isDark,
                          ),
                          _buildInfoRow(
                            context,
                            Icons.location_on_rounded,
                            'Location',
                            PortfolioData.location,
                            isDark,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 16),

                // ── Career Goals Card ──────────────────────────
                FadeInSlide(
                  delay: const Duration(milliseconds: 400),
                  child: InteractiveCard(
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.all(10),
                                decoration: BoxDecoration(
                                  color: const Color(0xFFFFCA28).withValues(alpha: 0.15),
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: const Icon(
                                  Icons.rocket_launch_rounded,
                                  color: Color(0xFFFFCA28),
                                  size: 24,
                                ),
                              ),
                              const SizedBox(width: 14),
                              Text(
                                'Career Goal',
                                style: Theme.of(context)
                                    .textTheme
                                    .titleLarge
                                    ?.copyWith(fontWeight: FontWeight.bold),
                              ),
                            ],
                          ),
                          const SizedBox(height: 16),
                          Text(
                            PortfolioData.careerGoal,
                            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                                  height: 1.7,
                                  fontSize: isWide ? 16 : 14,
                                ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 16),

                // ── Interests/Hobbies ──────────────────────────
                FadeInSlide(
                  delay: const Duration(milliseconds: 500),
                  child: InteractiveCard(
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.all(10),
                                decoration: BoxDecoration(
                                  color: const Color(0xFFF05032).withValues(alpha: 0.15),
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: const Icon(
                                  Icons.favorite_rounded,
                                  color: Color(0xFFF05032),
                                  size: 24,
                                ),
                              ),
                              const SizedBox(width: 14),
                              Text(
                                'What I Love',
                                style: Theme.of(context)
                                    .textTheme
                                    .titleLarge
                                    ?.copyWith(fontWeight: FontWeight.bold),
                              ),
                            ],
                          ),
                          const SizedBox(height: 16),
                          Wrap(
                            spacing: 10,
                            runSpacing: 10,
                            children: [
                              _buildFloatingInterestChip('💻 Coding', isDark, 0),
                              _buildFloatingInterestChip('🤖 AI/ML', isDark, 100),
                              _buildFloatingInterestChip('📱 App Dev', isDark, 200),
                              _buildFloatingInterestChip('🎮 Gaming', isDark, 300),
                              _buildFloatingInterestChip('📚 Learning', isDark, 400),
                              _buildFloatingInterestChip('🌐 Open Source', isDark, 500),
                            ],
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

  Widget _buildSkeletonLoader() {
    return Column(
      children: const [
        SkeletonLoader(width: double.infinity, height: 180, borderRadius: 20),
        SizedBox(height: 16),
        SkeletonLoader(width: double.infinity, height: 280, borderRadius: 20),
        SizedBox(height: 16),
        SkeletonLoader(width: double.infinity, height: 180, borderRadius: 20),
      ],
    );
  }

  /// Builds a floating interest chip
  Widget _buildFloatingInterestChip(String label, bool isDark, int delayMs) {
    return FloatingWidget(
      offsetAmount: 3.0,
      duration: const Duration(seconds: 4),
      delayMs: delayMs,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: BoxDecoration(
          color: isDark
              ? AppColors.accent.withValues(alpha: 0.12)
              : AppColors.accent.withValues(alpha: 0.08),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: AppColors.accent.withValues(alpha: 0.3),
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w500,
            color: isDark ? Colors.white : AppColors.textDark,
          ),
        ),
      ),
    );
  }

  /// Builds a labeled info row with icon
  Widget _buildInfoRow(
    BuildContext context,
    IconData icon,
    String label,
    String value,
    bool isDark,
  ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Row(
        children: [
          Icon(
            icon,
            size: 20,
            color: AppColors.accent.withValues(alpha: 0.7),
          ),
          const SizedBox(width: 12),
          Text(
            '$label: ',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: isDark ? Colors.white70 : Colors.black54,
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: TextStyle(
                fontSize: 14,
                color: isDark ? Colors.white : Colors.black87,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
