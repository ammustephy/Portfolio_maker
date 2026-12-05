import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class HeroSectionWidget extends StatelessWidget {
  final VoidCallback onCreateTap;
  final VoidCallback onExploreTap;

  const HeroSectionWidget({
    super.key,
    required this.onCreateTap,
    required this.onExploreTap,
  });

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isDesktop = screenWidth > 950;

    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        color: AppColors.bgDark,
        image: DecorationImage(
          image: NetworkImage(
            'https://images.unsplash.com/photo-1618005182384-a83a8bd57fbe?w=1200&q=80',
          ),
          fit: BoxFit.cover,
          opacity: 0.05,
        ),
      ),
      padding: EdgeInsets.symmetric(
        horizontal: isDesktop ? 48 : 20,
        vertical: isDesktop ? 60 : 40,
      ),
      child: Center(
        child: Container(
          constraints: const BoxConstraints(maxWidth: 1280),
          child: Column(
            children: [
              // Top AI Badge
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                decoration: BoxDecoration(
                  color: AppColors.badgeBg,
                  borderRadius: BorderRadius.circular(30),
                  border: Border.all(
                    color: AppColors.primaryPurple.withOpacity(0.4),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.primaryPurple.withOpacity(0.2),
                      blurRadius: 16,
                    ),
                  ],
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 8,
                      height: 8,
                      decoration: const BoxDecoration(
                        color: AppColors.primaryPurpleLight,
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 8),
                    const Text(
                      'AI-Powered Portfolio Builder',
                      style: TextStyle(
                        color: AppColors.primaryPurpleLight,
                        fontWeight: FontWeight.w600,
                        fontSize: 13,
                        letterSpacing: 0.5,
                      ),
                    ),
                    const SizedBox(width: 6),
                    const Icon(Icons.auto_awesome, size: 14, color: AppColors.primaryPurpleLight),
                  ],
                ),
              ),

              const SizedBox(height: 28),

              // Main Headline
              ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 850),
                child: Text(
                  'Your career deserves more than a resume.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: isDesktop ? 54 : 34,
                    fontWeight: FontWeight.w900,
                    height: 1.12,
                    letterSpacing: -1.0,
                  ),
                ),
              ),

              const SizedBox(height: 20),

              // Subhead
              ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 680),
                child: Text(
                  'Create an AI-powered portfolio that transforms your skills, experience and projects into a professional digital experience.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: AppColors.textSecondary,
                    fontSize: isDesktop ? 18 : 15,
                    height: 1.6,
                  ),
                ),
              ),

              const SizedBox(height: 36),

              // Action Buttons
              Wrap(
                alignment: WrapAlignment.center,
                spacing: 16,
                runSpacing: 16,
                children: [
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      gradient: AppColors.primaryGradient,
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.primaryPurple.withOpacity(0.5),
                          blurRadius: 20,
                          offset: const Offset(0, 6),
                        ),
                      ],
                    ),
                    child: ElevatedButton(
                      onPressed: onCreateTap,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.transparent,
                        shadowColor: Colors.transparent,
                        padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 18),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: const Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            'Create My Portfolio',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(width: 8),
                          Icon(Icons.arrow_forward_rounded, size: 18, color: Colors.white),
                        ],
                      ),
                    ),
                  ),
                  OutlinedButton(
                    onPressed: onExploreTap,
                    style: OutlinedButton.styleFrom(
                      foregroundColor: Colors.white,
                      side: const BorderSide(color: AppColors.cardBorder, width: 1.5),
                      padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 18),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: const Text(
                      'Explore Examples',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 36),

              // Social Proof User Stack
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(
                    width: 100,
                    height: 32,
                    child: Stack(
                      children: const [
                        Positioned(left: 0, child: _AvatarCircle(color: Color(0xFF8B5CF6), label: 'A')),
                        Positioned(left: 20, child: _AvatarCircle(color: Color(0xFFEC4899), label: 'M')),
                        Positioned(left: 40, child: _AvatarCircle(color: Color(0xFF3B82F6), label: 'J')),
                        Positioned(left: 60, child: _AvatarCircle(color: Color(0xFF10B981), label: 'P')),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  const Text(
                    '2,400+ professionals building portfolios',
                    style: TextStyle(
                      color: AppColors.textSecondary,
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 50),

              // Mockup Showcase Browser Frame
              const HeroMockupCard(),
            ],
          ),
        ),
      ),
    );
  }
}

class _AvatarCircle extends StatelessWidget {
  final Color color;
  final String label;

  const _AvatarCircle({required this.color, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 32,
      height: 32,
      decoration: BoxDecoration(
        color: color,
        shape: BoxShape.circle,
        border: Border.all(color: AppColors.bgDark, width: 2),
      ),
      child: Center(
        child: Text(
          label,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 12,
          ),
        ),
      ),
    );
  }
}

class HeroMockupCard extends StatefulWidget {
  const HeroMockupCard({super.key});

  @override
  State<HeroMockupCard> createState() => _HeroMockupCardState();
}

class _HeroMockupCardState extends State<HeroMockupCard> {
  int _selectedTab = 0;

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isDesktop = screenWidth > 800;

    return Stack(
      clipBehavior: Clip.none,
      children: [
        // Glow backdrop behind browser frame
        Positioned(
          top: 40,
          left: 40,
          right: 40,
          bottom: 20,
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(24),
              boxShadow: [
                BoxShadow(
                  color: AppColors.primaryPurple.withOpacity(0.35),
                  blurRadius: 60,
                  spreadRadius: 10,
                ),
              ],
            ),
          ),
        ),

        // Main Browser Container
        Container(
          width: double.infinity,
          decoration: BoxDecoration(
            color: AppColors.surfaceDark,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: AppColors.cardBorder, width: 1.5),
            boxShadow: const [
              BoxShadow(
                color: Colors.black54,
                blurRadius: 40,
                offset: Offset(0, 20),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Browser Window Header
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                decoration: const BoxDecoration(
                  color: Color(0xFF16192B),
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(15),
                    topRight: Radius.circular(15),
                  ),
                  border: Border(
                    bottom: BorderSide(color: AppColors.cardBorder, width: 1),
                  ),
                ),
                child: Row(
                  children: [
                    const CircleAvatar(radius: 5, backgroundColor: Color(0xFFFF5F56)),
                    const SizedBox(width: 8),
                    const CircleAvatar(radius: 5, backgroundColor: Color(0xFFFFBD2E)),
                    const SizedBox(width: 8),
                    const CircleAvatar(radius: 5, backgroundColor: Color(0xFF27C93F)),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                        decoration: BoxDecoration(
                          color: AppColors.bgDark,
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: AppColors.cardBorder.withOpacity(0.5)),
                        ),
                        child: const Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.lock_rounded, size: 12, color: AppColors.textMuted),
                            SizedBox(width: 6),
                            Text(
                              'showfolio.com/p/alex-chen',
                              style: TextStyle(
                                color: AppColors.textSecondary,
                                fontSize: 13,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: AppColors.successGreen.withOpacity(0.15),
                        borderRadius: BorderRadius.circular(6),
                        border: Border.all(color: AppColors.successGreen.withOpacity(0.4)),
                      ),
                      child: const Row(
                        children: [
                          CircleAvatar(radius: 3, backgroundColor: AppColors.successGreen),
                          SizedBox(width: 6),
                          Text(
                            'LIVE',
                            style: TextStyle(
                              color: AppColors.successGreen,
                              fontWeight: FontWeight.bold,
                              fontSize: 11,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              // Mockup Inner Content Body
              Padding(
                padding: EdgeInsets.all(isDesktop ? 28.0 : 16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Portfolio Header Row
                    Flex(
                      direction: isDesktop ? Axis.horizontal : Axis.vertical,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: isDesktop ? CrossAxisAlignment.center : CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Container(
                              width: 64,
                              height: 64,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                gradient: AppColors.primaryGradient,
                                border: Border.all(color: AppColors.primaryPurple, width: 2),
                              ),
                              child: const Center(
                                child: Text(
                                  'AC',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 22,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(width: 16),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    const Text(
                                      'Alex Chen',
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 22,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    const SizedBox(width: 8),
                                    Container(
                                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                                      decoration: BoxDecoration(
                                        color: AppColors.primaryPurple.withOpacity(0.2),
                                        borderRadius: BorderRadius.circular(4),
                                      ),
                                      child: const Text(
                                        'Senior Flutter Engineer',
                                        style: TextStyle(
                                          color: AppColors.primaryPurpleLight,
                                          fontSize: 12,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 4),
                                const Row(
                                  children: [
                                    Icon(Icons.location_on_outlined, size: 14, color: AppColors.textMuted),
                                    SizedBox(width: 4),
                                    Text(
                                      'San Francisco, CA • Open to remote opportunities',
                                      style: TextStyle(
                                        color: AppColors.textSecondary,
                                        fontSize: 13,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ],
                        ),
                        if (!isDesktop) const SizedBox(height: 16),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                          decoration: BoxDecoration(
                            gradient: AppColors.primaryGradient,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: const Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(Icons.mail_outline_rounded, size: 16, color: Colors.white),
                              SizedBox(width: 6),
                              Text(
                                'Hire Alex',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 13,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 24),
                    const Divider(color: AppColors.cardBorder),
                    const SizedBox(height: 16),

                    // Interactive Tab Bar in Mockup
                    Row(
                      children: [
                        _MockupTab(
                          label: 'Featured Projects',
                          isSelected: _selectedTab == 0,
                          onTap: () => setState(() => _selectedTab = 0),
                        ),
                        _MockupTab(
                          label: 'Skills & Tech',
                          isSelected: _selectedTab == 1,
                          onTap: () => setState(() => _selectedTab = 1),
                        ),
                        _MockupTab(
                          label: 'Experience',
                          isSelected: _selectedTab == 2,
                          onTap: () => setState(() => _selectedTab = 2),
                        ),
                      ],
                    ),

                    const SizedBox(height: 20),

                    // Tab Content Body
                    if (_selectedTab == 0)
                      LayoutBuilder(
                        builder: (context, constraints) {
                          bool wide = constraints.maxWidth > 650;
                          return wide
                              ? Row(
                                  children: const [
                                    Expanded(
                                      child: _ProjectCard(
                                        title: 'FinTrack Pro',
                                        category: 'Flutter • iOS & Android',
                                        desc: 'AI financial analytics mobile app with custom Chart canvas, real-time sync & biometric security.',
                                        stars: '4.9 ★',
                                        accentColor: AppColors.primaryPurple,
                                      ),
                                    ),
                                    SizedBox(width: 16),
                                    Expanded(
                                      child: _ProjectCard(
                                        title: 'ShopFlow UI',
                                        category: 'Flutter Web & Desktop',
                                        desc: 'E-commerce dashboard system with offline-first Hive caching & GraphQL backend.',
                                        stars: '4.8 ★',
                                        accentColor: AppColors.accentCyan,
                                      ),
                                    ),
                                  ],
                                )
                              : Column(
                                  children: const [
                                    _ProjectCard(
                                      title: 'FinTrack Pro',
                                      category: 'Flutter • iOS & Android',
                                      desc: 'AI financial analytics mobile app with custom Chart canvas, real-time sync & biometric security.',
                                      stars: '4.9 ★',
                                      accentColor: AppColors.primaryPurple,
                                    ),
                                    SizedBox(height: 16),
                                    _ProjectCard(
                                      title: 'ShopFlow UI',
                                      category: 'Flutter Web & Desktop',
                                      desc: 'E-commerce dashboard system with offline-first Hive caching & GraphQL backend.',
                                      stars: '4.8 ★',
                                      accentColor: AppColors.accentCyan,
                                    ),
                                  ],
                                );
                        },
                      )
                    else if (_selectedTab == 1)
                      Wrap(
                        spacing: 10,
                        runSpacing: 10,
                        children: const [
                          _SkillChip(name: 'Flutter SDK', icon: Icons.flutter_dash),
                          _SkillChip(name: 'Dart', icon: Icons.code),
                          _SkillChip(name: 'Firebase Auth & Store', icon: Icons.local_fire_department),
                          _SkillChip(name: 'Riverpod State Mgmt', icon: Icons.alt_route),
                          _SkillChip(name: 'GraphQL API', icon: Icons.api),
                          _SkillChip(name: 'Custom Painters', icon: Icons.brush),
                          _SkillChip(name: 'App Store CI/CD', icon: Icons.build),
                        ],
                      )
                    else
                      Column(
                        children: const [
                          _ExperienceRow(
                            company: 'TechCorp Solutions',
                            role: 'Senior Flutter Developer',
                            period: '2023 - Present',
                            desc: 'Led mobile architecture for 2M+ active users. Scaled app performance by 40%.',
                          ),
                          SizedBox(height: 12),
                          _ExperienceRow(
                            company: 'MobileLab Agency',
                            role: 'Flutter Developer',
                            period: '2021 - 2023',
                            desc: 'Delivered 8 client cross-platform Flutter applications on iOS and Android.',
                          ),
                        ],
                      ),

                    const SizedBox(height: 24),

                    // Stats Footer Inside Mockup
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: AppColors.bgDark,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: AppColors.cardBorder),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: const [
                          _StatMiniItem(value: '5+ Years', label: 'Experience'),
                          _StatMiniItem(value: '18+', label: 'Apps Built'),
                          _StatMiniItem(value: '100%', label: 'Job Success'),
                          _StatMiniItem(value: '4.9/5.0', label: 'Rating'),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),

        // Floating Tech Pill Badges on Desktop
        if (isDesktop) ...[
          Positioned(
            top: -15,
            right: -20,
            child: _FloatingPill(
              icon: Icons.flutter_dash,
              title: 'Flutter Ready',
              color: const Color(0xFF02569B),
            ),
          ),
          Positioned(
            bottom: 40,
            left: -30,
            child: _FloatingPill(
              icon: Icons.auto_awesome,
              title: 'AI Portfolio',
              color: AppColors.primaryPurple,
            ),
          ),
        ]
      ],
    );
  }
}

class _MockupTab extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const _MockupTab({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        margin: const EdgeInsets.only(right: 8),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primaryPurple.withOpacity(0.2) : Colors.transparent,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: isSelected ? AppColors.primaryPurple : Colors.transparent,
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: isSelected ? Colors.white : AppColors.textSecondary,
            fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
            fontSize: 13,
          ),
        ),
      ),
    );
  }
}

class _ProjectCard extends StatelessWidget {
  final String title;
  final String category;
  final String desc;
  final String stars;
  final Color accentColor;

  const _ProjectCard({
    required this.title,
    required this.category,
    required this.desc,
    required this.stars,
    required this.accentColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.cardBg,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.cardBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                title,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: accentColor.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Text(
                  stars,
                  style: TextStyle(
                    color: accentColor,
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            category,
            style: const TextStyle(color: AppColors.textMuted, fontSize: 12),
          ),
          const SizedBox(height: 8),
          Text(
            desc,
            style: const TextStyle(color: AppColors.textSecondary, fontSize: 13),
          ),
        ],
      ),
    );
  }
}

class _SkillChip extends StatelessWidget {
  final String name;
  final IconData icon;

  const _SkillChip({required this.name, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: AppColors.cardBg,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.cardBorder),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: AppColors.primaryPurpleLight),
          const SizedBox(width: 8),
          Text(
            name,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 13,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}

class _ExperienceRow extends StatelessWidget {
  final String company;
  final String role;
  final String period;
  final String desc;

  const _ExperienceRow({
    required this.company,
    required this.role,
    required this.period,
    required this.desc,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.cardBg,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: AppColors.cardBorder),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: AppColors.primaryPurple.withOpacity(0.2),
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.work_outline, size: 16, color: AppColors.primaryPurpleLight),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      role,
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      ),
                    ),
                    Text(
                      period,
                      style: const TextStyle(color: AppColors.textMuted, fontSize: 12),
                    ),
                  ],
                ),
                Text(
                  company,
                  style: const TextStyle(color: AppColors.primaryPurpleLight, fontSize: 13),
                ),
                const SizedBox(height: 4),
                Text(
                  desc,
                  style: const TextStyle(color: AppColors.textSecondary, fontSize: 12),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _StatMiniItem extends StatelessWidget {
  final String value;
  final String label;

  const _StatMiniItem({required this.value, required this.label});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),
        Text(
          label,
          style: const TextStyle(
            color: AppColors.textMuted,
            fontSize: 11,
          ),
        ),
      ],
    );
  }
}

class _FloatingPill extends StatelessWidget {
  final IconData icon;
  final String title;
  final Color color;

  const _FloatingPill({
    required this.icon,
    required this.title,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        color: AppColors.cardBg,
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: color.withOpacity(0.5), width: 1.5),
        boxShadow: [
          BoxShadow(
            color: color.withOpacity(0.3),
            blurRadius: 16,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: color),
          const SizedBox(width: 8),
          Text(
            title,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 13,
            ),
          ),
        ],
      ),
    );
  }
}
