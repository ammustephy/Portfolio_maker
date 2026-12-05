import 'package:flutter/material.dart';

class ShowcaseProfile {
  final String name;
  final String role;
  final String location;
  final String bio;
  final List<String> skills;
  final Color badgeColor;
  final String avatarUrl;

  const ShowcaseProfile({
    required this.name,
    required this.role,
    required this.location,
    required this.bio,
    required this.skills,
    required this.badgeColor,
    required this.avatarUrl,
  });
}

class StepItem {
  final String number;
  final String title;
  final String description;
  final IconData icon;

  const StepItem({
    required this.number,
    required this.title,
    required this.description,
    required this.icon,
  });
}

class TemplateItem {
  final String title;
  final String category;
  final String description;
  final Color themeColor;
  final IconData icon;
  final String tag;

  const TemplateItem({
    required this.title,
    required this.category,
    required this.description,
    required this.themeColor,
    required this.icon,
    required this.tag,
  });
}

class PricingTier {
  final String name;
  final String price;
  final String period;
  final String description;
  final List<String> features;
  final bool isPopular;
  final String ctaText;

  const PricingTier({
    required this.name,
    required this.price,
    required this.period,
    required this.description,
    required this.features,
    this.isPopular = false,
    required this.ctaText,
  });
}

class ProfessionItem {
  final String name;
  final IconData icon;

  const ProfessionItem({required this.name, required this.icon});
}

class ShowfolioData {
  static const List<ShowcaseProfile> showcaseProfiles = [
    ShowcaseProfile(
      name: 'Alex Chen',
      role: 'Flutter & Mobile Developer',
      location: 'San Francisco, CA',
      bio: 'Crafting high performance cross-platform mobile apps with Flutter & Dart.',
      skills: ['Flutter', 'Dart', 'Firebase', 'State Mgmt', 'CI/CD'],
      badgeColor: Color(0xFF8B5CF6),
      avatarUrl: 'https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=150',
    ),
    ShowcaseProfile(
      name: 'Maria Santos',
      role: 'Lead UI/UX Designer',
      location: 'Barcelona, Spain',
      bio: 'Specializing in design systems, micro-interactions and digital accessibility.',
      skills: ['Figma', 'UI Design', 'Design System', 'Prototyping'],
      badgeColor: Color(0xFFEC4899),
      avatarUrl: 'https://images.unsplash.com/photo-1517841905240-472988babdf9?w=150',
    ),
    ShowcaseProfile(
      name: 'James Park',
      role: 'Senior Data Scientist',
      location: 'Seattle, WA',
      bio: 'Building machine learning pipelines and LLM applications for enterprise analytics.',
      skills: ['Python', 'TensorFlow', 'PyTorch', 'LLMs', 'SQL'],
      badgeColor: Color(0xFF3B82F6),
      avatarUrl: 'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=150',
    ),
    ShowcaseProfile(
      name: 'Priya Nair',
      role: 'Principal Product Manager',
      location: 'London, UK',
      bio: 'Scaling SaaS products from 0 to 10M ARR with data-driven product strategy.',
      skills: ['Product Strategy', 'Roadmapping', 'Agile', 'User Research'],
      badgeColor: Color(0xFF10B981),
      avatarUrl: 'https://images.unsplash.com/photo-1573496359142-b8d87734a5a2?w=150',
    ),
  ];

  static const List<StepItem> steps = [
    StepItem(
      number: '01',
      title: 'Import or paste info',
      description: 'Connect LinkedIn, GitHub, resume PDF or simply paste raw work highlights in seconds.',
      icon: Icons.assignment_outlined,
    ),
    StepItem(
      number: '02',
      title: 'AI transforms into story',
      description: 'Showfolio AI rewrites bullet points, highlights achievements, and curates portfolio layout.',
      icon: Icons.auto_awesome_outlined,
    ),
    StepItem(
      number: '03',
      title: 'Publish custom domain',
      description: 'Choose from modern themes and launch your personal showcase website instantly.',
      icon: Icons.rocket_launch_outlined,
    ),
  ];

  static const List<TemplateItem> templates = [
    TemplateItem(
      title: 'Modern Developer',
      category: 'Software & Web',
      description: 'Clean dark layout showcasing code snippets, GitHub stats, and interactive live demos.',
      themeColor: Color(0xFF8B5CF6),
      icon: Icons.code_rounded,
      tag: 'POPULAR',
    ),
    TemplateItem(
      title: 'Terminal CLI',
      category: 'DevOps & Backend',
      description: 'Interactive command-line inspired interface for backend, cloud & security engineers.',
      themeColor: Color(0xFF10B981),
      icon: Icons.terminal_rounded,
      tag: 'NEW',
    ),
    TemplateItem(
      title: 'Space 3D Showcase',
      category: 'Design & Creative',
      description: 'Rich dark cosmic aesthetic with glowing cards, smooth parallax and project carousels.',
      themeColor: Color(0xFF3B82F6),
      icon: Icons.auto_awesome_mosaic_rounded,
      tag: 'FEATURED',
    ),
    TemplateItem(
      title: 'Glassmorphic 3D',
      category: 'UI/UX & Products',
      description: 'Translucent glass card layers with vivid blur highlights and interactive case studies.',
      themeColor: Color(0xFFEC4899),
      icon: Icons.layers_rounded,
      tag: '3D UI',
    ),
    TemplateItem(
      title: 'Minimal Professional',
      category: 'Executive & PM',
      description: 'Typography-driven aesthetic ideal for product leaders, founders and consultants.',
      themeColor: Color(0xFFF59E0B),
      icon: Icons.article_rounded,
      tag: 'CLEAN',
    ),
  ];

  static const List<ProfessionItem> professions = [
    ProfessionItem(name: 'Software Developer', icon: Icons.developer_mode_rounded),
    ProfessionItem(name: 'Hardware Engineer', icon: Icons.memory_rounded),
    ProfessionItem(name: 'Embedded Engineer', icon: Icons.developer_board_rounded),
    ProfessionItem(name: 'Teacher', icon: Icons.school_rounded),
    ProfessionItem(name: 'Doctor', icon: Icons.local_hospital_rounded),
    ProfessionItem(name: 'Nurse', icon: Icons.medical_services_rounded),
    ProfessionItem(name: 'Designer', icon: Icons.palette_rounded),
    ProfessionItem(name: 'Other', icon: Icons.more_horiz_rounded),
  ];

  static const List<PricingTier> monthlyPricing = [
    PricingTier(
      name: 'Starter',
      price: '\$0',
      period: 'forever free',
      description: 'Essential AI portfolio builder for students and early career professionals.',
      features: [
        '1 Portfolio website',
        'Basic AI text enhancement',
        '3 Standard templates',
        'showfolio.com/your-name link',
        'Standard SSL security',
      ],
      ctaText: 'Get Started Free',
    ),
    PricingTier(
      name: 'Pro',
      price: '\$12',
      period: '/ month',
      description: 'Full power for active job seekers, freelancers and tech professionals.',
      features: [
        'Unlimited portfolio pages',
        'Custom domain (yourname.com)',
        'Advanced AI career assistant',
        'All 3D & Premium templates',
        'GitHub & Figma auto-sync',
        'Visitor analytics & insights',
        'Remove Showfolio branding',
      ],
      isPopular: true,
      ctaText: 'Start 14-Day Free Trial',
    ),
    PricingTier(
      name: 'Team & Studio',
      price: '\$29',
      period: '/ month',
      description: 'Collaborative showcase builder for agencies, studios, and hiring teams.',
      features: [
        'Up to 10 Team portfolios',
        'Shared custom domains',
        'Custom branding & CSS',
        'Priority AI content gen',
        'Dedicated success manager',
        'Export to HTML/PDF',
      ],
      ctaText: 'Contact Sales',
    ),
  ];

  static const List<PricingTier> yearlyPricing = [
    PricingTier(
      name: 'Starter',
      price: '\$0',
      period: 'forever free',
      description: 'Essential AI portfolio builder for students and early career professionals.',
      features: [
        '1 Portfolio website',
        'Basic AI text enhancement',
        '3 Standard templates',
        'showfolio.com/your-name link',
        'Standard SSL security',
      ],
      ctaText: 'Get Started Free',
    ),
    PricingTier(
      name: 'Pro',
      price: '\$9',
      period: '/ month (billed yearly)',
      description: 'Full power for active job seekers, freelancers and tech professionals.',
      features: [
        'Unlimited portfolio pages',
        'Custom domain (yourname.com)',
        'Advanced AI career assistant',
        'All 3D & Premium templates',
        'GitHub & Figma auto-sync',
        'Visitor analytics & insights',
        'Remove Showfolio branding',
      ],
      isPopular: true,
      ctaText: 'Start 14-Day Free Trial',
    ),
    PricingTier(
      name: 'Team & Studio',
      price: '\$24',
      period: '/ month (billed yearly)',
      description: 'Collaborative showcase builder for agencies, studios, and hiring teams.',
      features: [
        'Up to 10 Team portfolios',
        'Shared custom domains',
        'Custom branding & CSS',
        'Priority AI content gen',
        'Dedicated success manager',
        'Export to HTML/PDF',
      ],
      ctaText: 'Contact Sales',
    ),
  ];
}
