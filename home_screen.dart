import 'package:flutter/material.dart';
import 'package:animated_text_kit/animated_text_kit.dart';
import '../theme/app_theme.dart';
import '../utils/portfolio_data.dart';
import '../widgets/common_widgets.dart';
import '../widgets/animated_ui.dart';

/// Home screen with profile photo, name, animated bio, and welcome message
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    // Simulate loading data to show skeleton
    Future.delayed(const Duration(milliseconds: 1500), () {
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
            horizontal: isWide ? 48 : 24,
            vertical: 40,
          ),
          child: _isLoading 
              ? _buildSkeletonLoading(isWide)
              : Column(
                  children: [
                    const SizedBox(height: 20),

                    // ── Profile Avatar (Floating) ─────────────────
                    FadeInSlide(
                      duration: const Duration(milliseconds: 1000),
                      child: FloatingWidget(
                        offsetAmount: 12.0,
                        duration: const Duration(seconds: 4),
                        child: _buildProfileAvatar(isDark),
                      ),
                    ),
                    const SizedBox(height: 28),

                    // ── Name ────────────────────────────────────────
                    FadeInSlide(
                      delay: const Duration(milliseconds: 200),
                      child: Text(
                        PortfolioData.name,
                        style: Theme.of(context).textTheme.displayLarge?.copyWith(
                              fontSize: isWide ? 40 : 32,
                              letterSpacing: 1.5,
                            ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                    const SizedBox(height: 12),

                    // ── Animated Title ──────────────────────────────
                    FadeInSlide(
                      delay: const Duration(milliseconds: 300),
                      child: SizedBox(
                        height: 35,
                        child: AnimatedTextKit(
                          repeatForever: true,
                          animatedTexts: [
                            TypewriterAnimatedText(
                              'Flutter Developer',
                              textStyle: TextStyle(
                                fontSize: isWide ? 20 : 16,
                                color: AppColors.accent,
                                fontWeight: FontWeight.w500,
                              ),
                              speed: const Duration(milliseconds: 80),
                            ),
                            TypewriterAnimatedText(
                              'AI Enthusiast',
                              textStyle: TextStyle(
                                fontSize: isWide ? 20 : 16,
                                color: AppColors.accentLight,
                                fontWeight: FontWeight.w500,
                              ),
                              speed: const Duration(milliseconds: 80),
                            ),
                            TypewriterAnimatedText(
                              'Problem Solver',
                              textStyle: TextStyle(
                                fontSize: isWide ? 20 : 16,
                                color: AppColors.accentGlow,
                                fontWeight: FontWeight.w500,
                              ),
                              speed: const Duration(milliseconds: 80),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 28),

                    // ── Bio ─────────────────────────────────────────
                    FadeInSlide(
                      delay: const Duration(milliseconds: 400),
                      child: InteractiveCard(
                        child: Padding(
                          padding: const EdgeInsets.all(24),
                          child: Column(
                            children: [
                              Icon(
                                Icons.format_quote_rounded,
                                color: AppColors.accent.withValues(alpha: 0.6),
                                size: 32,
                              ),
                              const SizedBox(height: 12),
                              Text(
                                PortfolioData.shortBio,
                                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                                      height: 1.7,
                                      fontSize: isWide ? 17 : 15,
                                    ),
                                textAlign: TextAlign.center,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 32),

                    // ── Quick Stats ─────────────────────────────────
                    FadeInSlide(
                      delay: const Duration(milliseconds: 500),
                      child: _buildQuickStats(context, isDark, isWide),
                    ),
                    const SizedBox(height: 32),

                    // ── Welcome Message ─────────────────────────────
                    FadeInSlide(
                      delay: const Duration(milliseconds: 600),
                      child: InteractiveCard(
                        child: Padding(
                          padding: const EdgeInsets.all(20),
                          child: Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.all(12),
                                decoration: BoxDecoration(
                                  gradient: AppColors.accentGradient,
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: const Icon(
                                  Icons.waving_hand_rounded,
                                  color: Colors.white,
                                  size: 28,
                                ),
                              ),
                              const SizedBox(width: 16),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Welcome to my Portfolio!',
                                      style: Theme.of(context)
                                          .textTheme
                                          .titleLarge
                                          ?.copyWith(fontSize: isWide ? 18 : 16),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      'Explore my work, skills, and journey',
                                      style: Theme.of(context).textTheme.bodyMedium,
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 40),
                  ],
                ),
        ),
      ),
    );
  }

  Widget _buildSkeletonLoading(bool isWide) {
    return Column(
      children: [
        const SizedBox(height: 20),
        const SkeletonLoader(width: 140, height: 140, borderRadius: 70),
        const SizedBox(height: 28),
        SkeletonLoader(width: isWide ? 300 : 250, height: 40, borderRadius: 10),
        const SizedBox(height: 12),
        SkeletonLoader(width: isWide ? 200 : 180, height: 25, borderRadius: 10),
        const SizedBox(height: 28),
        SkeletonLoader(width: double.infinity, height: 150, borderRadius: 20),
        const SizedBox(height: 32),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: List.generate(
            3,
            (_) => const Expanded(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 6),
                child: SkeletonLoader(width: double.infinity, height: 120, borderRadius: 20),
              ),
            ),
          ),
        ),
      ],
    );
  }

  /// Builds the profile avatar with glow effect
  Widget _buildProfileAvatar(bool isDark) {
    return Container(
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: AppColors.accent.withValues(alpha: 0.4),
            blurRadius: 30,
            spreadRadius: 5,
          ),
        ],
      ),
      child: CircleAvatar(
        radius: 70,
        backgroundColor: AppColors.accent.withValues(alpha: 0.2),
        child: CircleAvatar(
          radius: 65,
          backgroundColor: isDark ? AppColors.cardDark : Colors.white,
          child: Text(
            PortfolioData.name[0].toUpperCase(),
            style: const TextStyle(
              fontSize: 52,
              fontWeight: FontWeight.bold,
              color: AppColors.accent,
            ),
          ),
        ),
      ),
    );
  }

  /// Builds the quick stats row
  Widget _buildQuickStats(BuildContext context, bool isDark, bool isWide) {
    final stats = [
      {'label': 'Projects', 'value': '${PortfolioData.projects.length}+', 'icon': Icons.code_rounded},
      {'label': 'Skills', 'value': '${PortfolioData.skills.length}+', 'icon': Icons.star_rounded},
      {'label': 'Year', 'value': PortfolioData.graduationYear, 'icon': Icons.school_rounded},
    ];

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: stats.map((stat) {
        return Expanded(
          child: InteractiveCard(
            margin: const EdgeInsets.symmetric(horizontal: 6),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 12),
              child: Column(
                children: [
                  FloatingWidget(
                    offsetAmount: 4.0,
                    duration: const Duration(seconds: 3),
                    child: Icon(
                      stat['icon'] as IconData,
                      color: AppColors.accent,
                      size: 28,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    stat['value'] as String,
                    style: TextStyle(
                      fontSize: isWide ? 24 : 20,
                      fontWeight: FontWeight.bold,
                      color: isDark ? Colors.white : AppColors.textDark,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    stat['label'] as String,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          fontSize: 12,
                        ),
                  ),
                ],
              ),
            ),
          ),
        );
      }).toList(),
    );
  }
}

