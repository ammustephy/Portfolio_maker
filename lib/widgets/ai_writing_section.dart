import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class AiWritingSectionWidget extends StatefulWidget {
  const AiWritingSectionWidget({super.key});

  @override
  State<AiWritingSectionWidget> createState() => _AiWritingSectionWidgetState();
}

class _AiWritingSectionWidgetState extends State<AiWritingSectionWidget> {
  int _activeModifier = 0;

  final List<Map<String, String>> _modifiers = [
    {
      'label': 'Add Metrics & Impact',
      'input': 'Built a payment checkout flow in Flutter for mobile users.',
      'output': 'Architected high-converting Flutter mobile payment gateway processing \$4.2M monthly volume with 99.98% transaction reliability & 120ms latency.',
      'icon': 'bar_chart',
    },
    {
      'label': 'Make Executive & Formal',
      'input': 'Fixed bugs and improved app speed for customers.',
      'output': 'Spearheaded comprehensive mobile application optimization, resolving 45+ critical bottlenecks to achieve 40% reduction in app startup time.',
      'icon': 'business_center',
    },
    {
      'label': 'Highlight Tech Architecture',
      'input': 'Used Firebase and state management for real time features.',
      'output': 'Engineered reactive real-time data sync pipeline utilizing Flutter Riverpod state management, Firebase Cloud Firestore, and WebSockets.',
      'icon': 'architecture',
    },
    {
      'label': 'Make Short & Punchy',
      'input': 'I was responsible for leading a team of 4 Flutter engineers.',
      'output': 'Led team of 4 Flutter engineers delivering enterprise cross-platform mobile apps ahead of schedule.',
      'icon': 'bolt',
    },
  ];

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isDesktop = screenWidth > 950;
    final activeItem = _modifiers[_activeModifier];

    return Container(
      width: double.infinity,
      color: AppColors.bgDarker,
      padding: EdgeInsets.symmetric(
        horizontal: isDesktop ? 48 : 20,
        vertical: 90,
      ),
      child: Center(
        child: Container(
          constraints: const BoxConstraints(maxWidth: 1280),
          child: Flex(
            direction: isDesktop ? Axis.horizontal : Axis.vertical,
            crossAxisAlignment: isDesktop ? CrossAxisAlignment.center : CrossAxisAlignment.start,
            children: [
              // Left Column: Text & Features
              Expanded(
                flex: isDesktop ? 5 : 0,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                      decoration: BoxDecoration(
                        color: AppColors.accentPink.withOpacity(0.15),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: AppColors.accentPink.withOpacity(0.3)),
                      ),
                      child: const Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.auto_awesome, size: 14, color: AppColors.accentPink),
                          SizedBox(width: 6),
                          Text(
                            'AI WRITING ASSISTANT',
                            style: TextStyle(
                              color: AppColors.accentPink,
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                              letterSpacing: 1.0,
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 20),

                    RichText(
                      text: TextSpan(
                        style: TextStyle(
                          fontSize: isDesktop ? 40 : 28,
                          fontWeight: FontWeight.bold,
                          height: 1.2,
                          color: Colors.white,
                        ),
                        children: [
                          const TextSpan(text: 'Your information goes in.\n'),
                          TextSpan(
                            text: 'Your story comes out.',
                            style: TextStyle(
                              foreground: Paint()
                                ..shader = AppColors.textGradient.createShader(
                                  const Rect.fromLTWH(0, 0, 400, 70),
                                ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 16),

                    const Text(
                      'Don\'t waste hours trying to write convincing descriptions. Showfolio\'s AI fine-tuned on tech resumes transforms raw bullet points into compelling executive summaries.',
                      style: TextStyle(
                        color: AppColors.textSecondary,
                        fontSize: 16,
                        height: 1.6,
                      ),
                    ),

                    const SizedBox(height: 28),

                    const _FeatureCheckItem(
                      title: 'Transforms raw notes into high-impact metrics',
                    ),
                    const SizedBox(height: 12),
                    const _FeatureCheckItem(
                      title: 'Tailors tone specifically for tech recruiters and hiring leads',
                    ),
                    const SizedBox(height: 12),
                    const _FeatureCheckItem(
                      title: 'Automatically highlights key frameworks, tools & system achievements',
                    ),

                    const SizedBox(height: 32),
                  ],
                ),
              ),

              if (isDesktop) const SizedBox(width: 48) else const SizedBox(height: 40),

              // Right Column: Interactive AI Demo Card
              Expanded(
                flex: isDesktop ? 6 : 0,
                child: Container(
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: AppColors.cardBg,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: AppColors.primaryPurple.withOpacity(0.4), width: 1.5),
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.primaryPurple.withOpacity(0.2),
                        blurRadius: 30,
                        offset: const Offset(0, 10),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Header title
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Row(
                            children: [
                              Icon(Icons.auto_awesome, color: AppColors.primaryPurpleLight, size: 18),
                              SizedBox(width: 8),
                              Text(
                                'Interactive AI Transformer',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                ),
                              ),
                            ],
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                            decoration: BoxDecoration(
                              color: AppColors.primaryPurple.withOpacity(0.2),
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: const Text(
                              'GPT-4o Enhanced',
                              style: TextStyle(
                                color: AppColors.primaryPurpleLight,
                                fontSize: 11,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 20),

                      // Modifier selection pills
                      const Text(
                        'Select AI Enhancement Style:',
                        style: TextStyle(color: AppColors.textMuted, fontSize: 12, fontWeight: FontWeight.w600),
                      ),
                      const SizedBox(height: 10),

                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: _modifiers.asMap().entries.map((entry) {
                          final index = entry.key;
                          final isSelected = _activeModifier == index;
                          return ChoiceChip(
                            label: Text(entry.value['label']!),
                            selected: isSelected,
                            onSelected: (_) => setState(() => _activeModifier = index),
                            selectedColor: AppColors.primaryPurple,
                            backgroundColor: AppColors.surfaceDark,
                            labelStyle: TextStyle(
                              color: isSelected ? Colors.white : AppColors.textSecondary,
                              fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                              fontSize: 12,
                            ),
                            side: BorderSide(
                              color: isSelected ? AppColors.primaryPurpleLight : AppColors.cardBorder,
                            ),
                          );
                        }).toList(),
                      ),

                      const SizedBox(height: 24),

                      // Raw Input Container
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: AppColors.bgDark,
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(color: AppColors.cardBorder),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Row(
                              children: [
                                Icon(Icons.edit_note_rounded, size: 14, color: AppColors.textMuted),
                                SizedBox(width: 6),
                                Text(
                                  'RAW DRAFT INPUT',
                                  style: TextStyle(
                                    color: AppColors.textMuted,
                                    fontSize: 11,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 6),
                            Text(
                              activeItem['input']!,
                              style: const TextStyle(
                                color: AppColors.textSecondary,
                                fontSize: 14,
                                fontStyle: FontStyle.italic,
                              ),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 14),

                      const Center(
                        child: Icon(Icons.arrow_downward_rounded, color: AppColors.primaryPurpleLight, size: 20),
                      ),

                      const SizedBox(height: 14),

                      // Transformed AI Output Container
                      AnimatedSwitcher(
                        duration: const Duration(milliseconds: 300),
                        child: Container(
                          key: ValueKey(_activeModifier),
                          width: double.infinity,
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [
                                AppColors.primaryPurple.withOpacity(0.2),
                                AppColors.primaryIndigo.withOpacity(0.2),
                              ],
                            ),
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: AppColors.primaryPurpleLight),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Row(
                                    children: [
                                      Icon(Icons.auto_awesome, size: 14, color: AppColors.primaryPurpleLight),
                                      SizedBox(width: 6),
                                      Text(
                                        'AI TRANSFORMED STORY',
                                        style: TextStyle(
                                          color: AppColors.primaryPurpleLight,
                                          fontSize: 11,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ],
                                  ),
                                  Text(
                                    'Ready to copy',
                                    style: TextStyle(color: AppColors.successGreen, fontSize: 11, fontWeight: FontWeight.bold),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 8),
                              Text(
                                activeItem['output']!,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 14,
                                  height: 1.5,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _FeatureCheckItem extends StatelessWidget {
  final String title;

  const _FeatureCheckItem({required this.title});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.all(4),
          decoration: const BoxDecoration(
            color: AppColors.successGreen,
            shape: BoxShape.circle,
          ),
          child: const Icon(Icons.check, size: 12, color: Colors.black),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            title,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 15,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ],
    );
  }
}
