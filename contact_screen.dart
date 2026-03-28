import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../theme/app_theme.dart';
import '../utils/portfolio_data.dart';
import '../widgets/common_widgets.dart';

/// Contact screen with email, phone, and social media links
class ContactScreen extends StatefulWidget {
  const ContactScreen({super.key});

  @override
  State<ContactScreen> createState() => _ContactScreenState();
}

class _ContactScreenState extends State<ContactScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );
    _fadeAnimation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOut,
    );
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final screenWidth = MediaQuery.of(context).size.width;
    final isWide = screenWidth > 600;

    return GradientBackground(
      child: SafeArea(
        child: FadeTransition(
          opacity: _fadeAnimation,
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            padding: EdgeInsets.symmetric(
              horizontal: isWide ? 48 : 20,
              vertical: 24,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SectionTitle(
                  title: 'Contact Me',
                  subtitle: 'Let\'s connect and build something amazing',
                ),

                // ── Contact Header ──────────────────────────────
                GlassCard(
                  borderColor: AppColors.accent.withValues(alpha: 0.3),
                  child: Column(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          gradient: AppColors.accentGradient,
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: AppColors.accent.withValues(alpha: 0.4),
                              blurRadius: 20,
                              spreadRadius: 3,
                            ),
                          ],
                        ),
                        child: const Icon(
                          Icons.mail_rounded,
                          color: Colors.white,
                          size: 36,
                        ),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        'Get In Touch',
                        style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'I\'m always open to discussing new projects, creative ideas, or opportunities to be part of your vision.',
                        textAlign: TextAlign.center,
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              height: 1.6,
                            ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 8),

                // ── Contact Details ─────────────────────────────
                _buildContactTile(
                  context,
                  Icons.email_rounded,
                  'Email',
                  PortfolioData.email,
                  'mailto:${PortfolioData.email}',
                  const Color(0xFF6C63FF),
                  isDark,
                ),
                _buildContactTile(
                  context,
                  Icons.phone_rounded,
                  'Phone',
                  PortfolioData.phone,
                  'tel:${PortfolioData.phone}',
                  const Color(0xFF00BFA6),
                  isDark,
                ),
                _buildContactTile(
                  context,
                  Icons.location_on_rounded,
                  'Location',
                  PortfolioData.location,
                  null,
                  const Color(0xFFF05032),
                  isDark,
                ),
                const SizedBox(height: 8),

                // ── Social Media Links ──────────────────────────
                GlassCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Follow Me',
                        style: Theme.of(context)
                            .textTheme
                            .titleLarge
                            ?.copyWith(fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 20),
                      _buildSocialLink(
                        context,
                        Icons.work_outline_rounded,
                        'LinkedIn',
                        PortfolioData.linkedIn,
                        const Color(0xFF0A66C2),
                        isDark,
                      ),
                      const SizedBox(height: 12),
                      _buildSocialLink(
                        context,
                        Icons.code_rounded,
                        'GitHub',
                        PortfolioData.github,
                        isDark ? Colors.white : Colors.black87,
                        isDark,
                      ),
                      const SizedBox(height: 12),
                          _buildSocialLink(
                            context,
                            Icons.analytics_rounded,
                            'Code Tracker',
                            PortfolioData.codeTracker,
                            const Color(0xFF00BFA6),
                            isDark,
                          ),
                    ],
                  ),
                ),
                const SizedBox(height: 8),

                // ── Footer ──────────────────────────────────────
                GlassCard(
                  opacity: 0.05,
                  child: Column(
                    children: [
                      Text(
                        'Made with ❤️ using Flutter',
                        style: TextStyle(
                          fontSize: 14,
                          color: isDark ? Colors.white54 : Colors.black45,
                          fontWeight: FontWeight.w500,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 6),
                      Text(
                        '© 2026 ${PortfolioData.name}. All rights reserved.',
                        style: TextStyle(
                          fontSize: 12,
                          color: isDark ? Colors.white38 : Colors.black38,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 40),
              ],
            ),
          ),
        ),
      ),
    );
  }

  /// Builds a contact info tile
  Widget _buildContactTile(
    BuildContext context,
    IconData icon,
    String label,
    String value,
    String? url,
    Color color,
    bool isDark,
  ) {
    return GlassCard(
      margin: const EdgeInsets.only(bottom: 8),
      child: InkWell(
        onTap: url != null
            ? () async {
                final uri = Uri.parse(url);
                if (await canLaunchUrl(uri)) {
                  await launchUrl(uri);
                }
              }
            : null,
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.15),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: color, size: 24),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    label,
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                      color: isDark ? Colors.white54 : Colors.black45,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    value,
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      color: isDark ? Colors.white : Colors.black87,
                    ),
                  ),
                ],
              ),
            ),
            if (url != null)
              Icon(
                Icons.arrow_forward_ios_rounded,
                size: 16,
                color: isDark ? Colors.white30 : Colors.black26,
              ),
          ],
        ),
      ),
    );
  }

  /// Builds a social media link row
  Widget _buildSocialLink(
    BuildContext context,
    IconData icon,
    String name,
    String url,
    Color color,
    bool isDark,
  ) {
    return InkWell(
      onTap: () async {
        final uri = Uri.parse(url);
        if (await canLaunchUrl(uri)) {
          await launchUrl(uri, mode: LaunchMode.externalApplication);
        }
      },
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: color.withValues(alpha: isDark ? 0.1 : 0.06),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: color.withValues(alpha: 0.2),
          ),
        ),
        child: Row(
          children: [
            Icon(icon, color: color, size: 24),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      color: isDark ? Colors.white : Colors.black87,
                    ),
                  ),
                  Text(
                    url,
                    style: TextStyle(
                      fontSize: 12,
                      color: isDark ? Colors.white38 : Colors.black38,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
            Icon(
              Icons.open_in_new_rounded,
              size: 18,
              color: color.withValues(alpha: 0.7),
            ),
          ],
        ),
      ),
    );
  }
}
