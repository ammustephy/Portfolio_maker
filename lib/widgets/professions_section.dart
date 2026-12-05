import 'package:flutter/material.dart';
import '../models/showfolio_models.dart';
import '../theme/app_theme.dart';

class ProfessionsSectionWidget extends StatefulWidget {
  const ProfessionsSectionWidget({super.key});

  @override
  State<ProfessionsSectionWidget> createState() => _ProfessionsSectionWidgetState();
}

class _ProfessionsSectionWidgetState extends State<ProfessionsSectionWidget> {
  int _selectedProfession = 0;

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isDesktop = screenWidth > 900;

    return Container(
      width: double.infinity,
      color: AppColors.bgDarker,
      padding: EdgeInsets.symmetric(
        horizontal: isDesktop ? 48 : 20,
        vertical: 80,
      ),
      child: Center(
        child: Container(
          constraints: const BoxConstraints(maxWidth: 1280),
          child: Column(
            children: [
              // Title
              Text(
                'Built for your specific career field.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: isDesktop ? 36 : 24,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 12),

              const Text(
                'Select your domain to tailor AI suggestions and showcase layouts.',
                textAlign: TextAlign.center,
                style: TextStyle(color: AppColors.textSecondary, fontSize: 15),
              ),

              const SizedBox(height: 36),

              // Interactive Profession Pills
              Wrap(
                alignment: WrapAlignment.center,
                spacing: 12,
                runSpacing: 12,
                children: ShowfolioData.professions.asMap().entries.map((entry) {
                  final index = entry.key;
                  final prof = entry.value;
                  final isSelected = _selectedProfession == index;

                  return InkWell(
                    onTap: () => setState(() => _selectedProfession = index),
                    borderRadius: BorderRadius.circular(30),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
                      decoration: BoxDecoration(
                        color: isSelected
                            ? AppColors.primaryPurple
                            : AppColors.cardBg,
                        borderRadius: BorderRadius.circular(30),
                        border: Border.all(
                          color: isSelected
                              ? AppColors.primaryPurpleLight
                              : AppColors.cardBorder,
                        ),
                        boxShadow: [
                          if (isSelected)
                            BoxShadow(
                              color: AppColors.primaryPurple.withOpacity(0.4),
                              blurRadius: 16,
                            ),
                        ],
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            prof.icon,
                            size: 18,
                            color: isSelected ? Colors.white : AppColors.primaryPurpleLight,
                          ),
                          const SizedBox(width: 8),
                          Text(
                            prof.name,
                            style: TextStyle(
                              color: isSelected ? Colors.white : AppColors.textSecondary,
                              fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                              fontSize: 14,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }).toList(),
              ),

              const SizedBox(height: 64),

              // 3 Value Proposition Cards
              Flex(
                direction: isDesktop ? Axis.horizontal : Axis.vertical,
                spacing: 24,
                children: const [
                  Expanded(
                    flex: 1,
                    child: _ValuePropCard(
                      icon: Icons.bolt_rounded,
                      title: 'Live in minutes',
                      description: 'No technical setup. Import your resume or LinkedIn profile and let AI format your site instantly.',
                      accentColor: Color(0xFFF59E0B),
                    ),
                  ),
                  Expanded(
                    flex: 1,
                    child: _ValuePropCard(
                      icon: Icons.auto_awesome,
                      title: 'Built to impress',
                      description: 'Pixel-perfect mobile responsiveness, ultra-fast global CDN hosting, and high converting layouts.',
                      accentColor: AppColors.primaryPurpleLight,
                    ),
                  ),
                  Expanded(
                    flex: 1,
                    child: _ValuePropCard(
                      icon: Icons.lock_rounded,
                      title: 'Always yours',
                      description: 'Connect your custom domain, own your content, and export clean HTML/CSS code whenever you choose.',
                      accentColor: AppColors.accentCyan,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ValuePropCard extends StatefulWidget {
  final IconData icon;
  final String title;
  final String description;
  final Color accentColor;

  const _ValuePropCard({
    required this.icon,
    required this.title,
    required this.description,
    required this.accentColor,
  });

  @override
  State<_ValuePropCard> createState() => _ValuePropCardState();
}

class _ValuePropCardState extends State<_ValuePropCard> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.all(28),
        decoration: BoxDecoration(
          color: AppColors.cardBg,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: _isHovered ? widget.accentColor : AppColors.cardBorder,
            width: _isHovered ? 1.5 : 1.0,
          ),
          boxShadow: [
            if (_isHovered)
              BoxShadow(
                color: widget.accentColor.withOpacity(0.2),
                blurRadius: 20,
                offset: const Offset(0, 6),
              ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: widget.accentColor.withOpacity(0.15),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(widget.icon, size: 24, color: widget.accentColor),
            ),
            const SizedBox(height: 20),
            Text(
              widget.title,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 18,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              widget.description,
              style: const TextStyle(
                color: AppColors.textSecondary,
                fontSize: 14,
                height: 1.5,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
