import 'package:flutter/material.dart';
import 'theme/app_theme.dart';
import 'widgets/header.dart';
import 'widgets/hero_section.dart';
import 'widgets/showcase_section.dart';
import 'widgets/how_it_works_section.dart';
import 'widgets/ai_writing_section.dart';
import 'widgets/templates_section.dart';
import 'widgets/professions_section.dart';
import 'widgets/pricing_section.dart';
import 'widgets/cta_and_footer_section.dart';
import 'features/portfolio_builder/presentation/portfolio_builder_modal.dart';

void main() {
  runApp(const ShowfolioApp());
}

class ShowfolioApp extends StatelessWidget {
  const ShowfolioApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SHOWFOLIO - AI Portfolio Builder',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.darkTheme,
      home: const ShowfolioLandingPage(),
    );
  }
}

class ShowfolioLandingPage extends StatefulWidget {
  const ShowfolioLandingPage({super.key});

  @override
  State<ShowfolioLandingPage> createState() => _ShowfolioLandingPageState();
}

class _ShowfolioLandingPageState extends State<ShowfolioLandingPage> {
  final ScrollController _scrollController = ScrollController();

  final GlobalKey _heroKey = GlobalKey();
  final GlobalKey _showcaseKey = GlobalKey();
  final GlobalKey _howItWorksKey = GlobalKey();
  final GlobalKey _aiWritingKey = GlobalKey();
  final GlobalKey _templatesKey = GlobalKey();
  final GlobalKey _professionsKey = GlobalKey();
  final GlobalKey _pricingKey = GlobalKey();

  void _scrollToSection(String section) {
    GlobalKey? key;
    switch (section) {
      case 'Hero':
        key = _heroKey;
        break;
      case 'Features':
        key = _aiWritingKey;
        break;
      case 'Templates':
        key = _templatesKey;
        break;
      case 'HowItWorks':
        key = _howItWorksKey;
        break;
      case 'Pricing':
        key = _pricingKey;
        break;
    }

    if (key != null && key.currentContext != null) {
      Scrollable.ensureVisible(
        key.currentContext!,
        duration: const Duration(milliseconds: 600),
        curve: Curves.easeInOut,
      );
    }
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgDark,
      appBar: HeaderWidget(onNavTap: _scrollToSection),
      endDrawer: _MobileDrawer(onNavTap: _scrollToSection),
      body: SingleChildScrollView(
        controller: _scrollController,
        child: Column(
          children: [
            KeyedSubtree(
              key: _heroKey,
              child: HeroSectionWidget(
                onCreateTap: () => PortfolioBuilderModal.show(context),
                onExploreTap: () => _scrollToSection('Templates'),
              ),
            ),
            KeyedSubtree(
              key: _showcaseKey,
              child: const ShowcaseSectionWidget(),
            ),
            KeyedSubtree(
              key: _howItWorksKey,
              child: const HowItWorksSectionWidget(),
            ),
            KeyedSubtree(
              key: _aiWritingKey,
              child: const AiWritingSectionWidget(),
            ),
            KeyedSubtree(
              key: _templatesKey,
              child: const TemplatesSectionWidget(),
            ),
            KeyedSubtree(
              key: _professionsKey,
              child: const ProfessionsSectionWidget(),
            ),
            KeyedSubtree(
              key: _pricingKey,
              child: const PricingSectionWidget(),
            ),
            CtaAndFooterSectionWidget(
              onCreateTap: () => PortfolioBuilderModal.show(context),
            ),
          ],
        ),
      ),
    );
  }
}

class _MobileDrawer extends StatelessWidget {
  final Function(String) onNavTap;

  const _MobileDrawer({required this.onNavTap});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: AppColors.bgDarker,
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Row(
                children: [
                  Container(
                    width: 32,
                    height: 32,
                    decoration: BoxDecoration(
                      gradient: AppColors.primaryGradient,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Center(
                      child: Text(
                        'SF',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  const Text(
                    'SHOWFOLIO',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                    ),
                  ),
                ],
              ),
            ),
            const Divider(color: AppColors.cardBorder),
            _DrawerItem(
              title: 'Features',
              icon: Icons.auto_awesome,
              onTap: () {
                Navigator.pop(context);
                onNavTap('Features');
              },
            ),
            _DrawerItem(
              title: 'Templates',
              icon: Icons.dashboard_outlined,
              onTap: () {
                Navigator.pop(context);
                onNavTap('Templates');
              },
            ),
            _DrawerItem(
              title: 'How it works',
              icon: Icons.rocket_launch_outlined,
              onTap: () {
                Navigator.pop(context);
                onNavTap('HowItWorks');
              },
            ),
            _DrawerItem(
              title: 'Pricing',
              icon: Icons.sell_outlined,
              onTap: () {
                Navigator.pop(context);
                onNavTap('Pricing');
              },
            ),
            const Spacer(),
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pop(context);
                    onNavTap('Pricing');
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primaryPurple,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                  child: const Text(
                    'Create Portfolio',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _DrawerItem extends StatelessWidget {
  final String title;
  final IconData icon;
  final VoidCallback onTap;

  const _DrawerItem({
    required this.title,
    required this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon, color: AppColors.primaryPurpleLight),
      title: Text(
        title,
        style: const TextStyle(color: Colors.white, fontSize: 16),
      ),
      onTap: onTap,
    );
  }
}
