import 'package:flutter/material.dart';
import '../../../models/showfolio_models.dart';
import '../../../theme/app_theme.dart';
import '../../auth/domain/auth_state.dart';
import '../../auth/presentation/auth_modal.dart';
import '../../payment/presentation/payment_modal.dart';

class PortfolioBuilderModal extends StatefulWidget {
  const PortfolioBuilderModal({super.key});

  static void show(BuildContext context) {
    if (!AuthState().isLoggedIn) {
      AuthModal.show(
        context,
        onSuccess: () {
          showDialog(
            context: context,
            barrierDismissible: false,
            builder: (context) => const PortfolioBuilderModal(),
          );
        },
      );
    } else {
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (context) => const PortfolioBuilderModal(),
      );
    }
  }

  @override
  State<PortfolioBuilderModal> createState() => _PortfolioBuilderModalState();
}

class _PortfolioBuilderModalState extends State<PortfolioBuilderModal> {
  int _currentStep = 0;
  bool _isGenerating = false;
  bool _isPaid = false;
  bool _isComplete = false;

  // Form State
  String _selectedIndustry = 'Software Developer';
  String _selectedTemplate = 'Modern Developer';
  final _nameController = TextEditingController(text: 'Stephy RN');
  final _titleController = TextEditingController(text: 'Flutter & Cross-Platform Engineer');
  final _bioController = TextEditingController(
    text: 'Building high performance mobile & web applications with Flutter, Node.js and AI APIs.',
  );
  String _profilePicUrl = 'https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=150';

  final List<String> _skills = ['Flutter', 'Dart', 'Node.js', 'Firebase', 'REST API'];
  final _skillInputController = TextEditingController();

  final _projectTitleController = TextEditingController(text: 'AiroTrack Fleet System');
  final _projectDescController = TextEditingController(text: 'IoT vehicle tracking dashboard with real-time GPS telemetry.');
  final _projectVideoUrlController = TextEditingController(text: 'https://youtube.com/watch?v=example_demo');
  final _projectDemoUrlController = TextEditingController(text: 'https://airotrack.app');

  void _nextStep() {
    if (_currentStep < 3) {
      setState(() => _currentStep++);
    } else if (_currentStep == 3) {
      _startAiGeneration();
    }
  }

  void _prevStep() {
    if (_currentStep > 0) {
      setState(() => _currentStep--);
    }
  }

  void _startAiGeneration() async {
    setState(() {
      _isGenerating = true;
    });

    await Future.delayed(const Duration(seconds: 2));

    if (mounted) {
      setState(() {
        _isGenerating = false;
      });

      // Trigger Payment before final publication link
      PaymentModal.show(
        context,
        planName: 'Pro 3D Portfolio',
        price: '\$12',
        onPaymentSuccess: () {
          setState(() {
            _isPaid = true;
            _isComplete = true;
            _currentStep = 4;
          });
        },
      );
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _titleController.dispose();
    _bioController.dispose();
    _skillInputController.dispose();
    _projectTitleController.dispose();
    _projectDescController.dispose();
    _projectVideoUrlController.dispose();
    _projectDemoUrlController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isDesktop = screenWidth > 700;

    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: EdgeInsets.symmetric(
        horizontal: isDesktop ? 40 : 16,
        vertical: 24,
      ),
      child: Container(
        constraints: const BoxConstraints(maxWidth: 850),
        height: 720,
        decoration: BoxDecoration(
          color: AppColors.surfaceDark,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: AppColors.primaryPurple.withOpacity(0.5), width: 1.5),
          boxShadow: [
            BoxShadow(
              color: AppColors.primaryPurple.withOpacity(0.35),
              blurRadius: 40,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: Column(
          children: [
            // Modal Header
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 18),
              decoration: const BoxDecoration(
                color: AppColors.cardBg,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(22),
                  topRight: Radius.circular(22),
                ),
                border: Border(
                  bottom: BorderSide(color: AppColors.cardBorder),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: AppColors.primaryPurple.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Icon(Icons.auto_awesome, color: AppColors.primaryPurpleLight, size: 18),
                      ),
                      const SizedBox(width: 12),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'AI Portfolio Builder',
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 18,
                            ),
                          ),
                          Text(
                            _isComplete ? 'Portfolio Published & Live 🎉' : 'Step ${_currentStep + 1} of 4',
                            style: const TextStyle(
                              color: AppColors.textSecondary,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  IconButton(
                    icon: const Icon(Icons.close_rounded, color: AppColors.textSecondary),
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                ],
              ),
            ),

            // Progress Indicator
            if (!_isComplete)
              LinearProgressIndicator(
                value: (_currentStep + 1) / 4,
                backgroundColor: AppColors.cardBg,
                color: AppColors.primaryPurpleLight,
                minHeight: 3,
              ),

            // Modal Body
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: _isGenerating
                    ? _buildGeneratingState()
                    : _buildStepContent(),
              ),
            ),

            // Modal Footer Actions
            if (!_isGenerating)
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                decoration: const BoxDecoration(
                  color: AppColors.cardBg,
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(22),
                    bottomRight: Radius.circular(22),
                  ),
                  border: Border(
                    top: BorderSide(color: AppColors.cardBorder),
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    if (_currentStep > 0 && !_isComplete)
                      OutlinedButton(
                        onPressed: _prevStep,
                        style: OutlinedButton.styleFrom(
                          foregroundColor: Colors.white,
                          side: const BorderSide(color: AppColors.cardBorder),
                        ),
                        child: const Text('Back'),
                      )
                    else
                      const SizedBox.shrink(),
                    ElevatedButton(
                      onPressed: _isComplete
                          ? () => Navigator.of(context).pop()
                          : _nextStep,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primaryPurple,
                        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
                      ),
                      child: Row(
                        children: [
                          Text(
                            _isComplete
                                ? 'Done & Close'
                                : (_currentStep == 3 ? 'Generate & Pay' : 'Continue'),
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(width: 6),
                          Icon(
                            _isComplete
                                ? Icons.check_circle_rounded
                                : (_currentStep == 3 ? Icons.payment_rounded : Icons.arrow_forward_rounded),
                            size: 16,
                            color: Colors.white,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildStepContent() {
    switch (_currentStep) {
      case 0:
        return _buildStep1Industry();
      case 1:
        return _buildStep2Template();
      case 2:
        return _buildStep3BasicInfo();
      case 3:
        return _buildStep4SkillsAndProjects();
      case 4:
        return _buildStep5Success();
      default:
        return Container();
    }
  }

  Widget _buildStep1Industry() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Choose your industry',
          style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 6),
        const Text(
          'Select your field to customize AI prompt tone and 3D environment graphics.',
          style: TextStyle(color: AppColors.textSecondary, fontSize: 14),
        ),
        const SizedBox(height: 20),
        Expanded(
          child: GridView.builder(
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 14,
              mainAxisSpacing: 14,
              childAspectRatio: 2.5,
            ),
            itemCount: ShowfolioData.professions.length,
            itemBuilder: (context, index) {
              final prof = ShowfolioData.professions[index];
              final isSelected = _selectedIndustry == prof.name;

              return InkWell(
                onTap: () => setState(() => _selectedIndustry = prof.name),
                borderRadius: BorderRadius.circular(12),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                  decoration: BoxDecoration(
                    color: isSelected ? AppColors.primaryPurple.withOpacity(0.25) : AppColors.cardBg,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: isSelected ? AppColors.primaryPurpleLight : AppColors.cardBorder,
                      width: isSelected ? 1.5 : 1.0,
                    ),
                  ),
                  child: Row(
                    children: [
                      Icon(prof.icon, color: isSelected ? AppColors.primaryPurpleLight : AppColors.textMuted),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          prof.name,
                          style: TextStyle(
                            color: isSelected ? Colors.white : AppColors.textSecondary,
                            fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                            fontSize: 13,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildStep2Template() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Graphics portfolio styles for $_selectedIndustry',
          style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 6),
        const Text(
          'Select your preferred WebGL 3D/2D visual rendering layout.',
          style: TextStyle(color: AppColors.textSecondary, fontSize: 14),
        ),
        const SizedBox(height: 20),
        Expanded(
          child: ListView.separated(
            itemCount: ShowfolioData.templates.length,
            separatorBuilder: (_, __) => const SizedBox(height: 12),
            itemBuilder: (context, index) {
              final tpl = ShowfolioData.templates[index];
              final isSelected = _selectedTemplate == tpl.title;

              return InkWell(
                onTap: () => setState(() => _selectedTemplate = tpl.title),
                borderRadius: BorderRadius.circular(12),
                child: Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: isSelected ? AppColors.cardBg : AppColors.bgDark,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: isSelected ? tpl.themeColor : AppColors.cardBorder,
                      width: isSelected ? 2.0 : 1.0,
                    ),
                  ),
                  child: Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: tpl.themeColor.withOpacity(0.15),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Icon(tpl.icon, color: tpl.themeColor),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Text(
                                  tpl.title,
                                  style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 15),
                                ),
                                const SizedBox(width: 8),
                                Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                                  decoration: BoxDecoration(
                                    color: tpl.themeColor.withOpacity(0.2),
                                    borderRadius: BorderRadius.circular(4),
                                  ),
                                  child: Text(
                                    tpl.tag,
                                    style: TextStyle(color: tpl.themeColor, fontSize: 10, fontWeight: FontWeight.bold),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 4),
                            Text(
                              tpl.description,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(color: AppColors.textSecondary, fontSize: 12),
                            ),
                          ],
                        ),
                      ),
                      if (isSelected)
                        Icon(Icons.check_circle_rounded, color: tpl.themeColor, size: 22),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildStep3BasicInfo() {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Personal Details & Profile Picture',
            style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 20),

          // Profile Picture Upload Row
          Row(
            children: [
              CircleAvatar(
                radius: 36,
                backgroundImage: NetworkImage(_profilePicUrl),
                backgroundColor: AppColors.primaryPurple.withOpacity(0.2),
              ),
              const SizedBox(width: 16),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ElevatedButton.icon(
                    onPressed: () {
                      setState(() {
                        _profilePicUrl = 'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=150';
                      });
                    },
                    icon: const Icon(Icons.upload_file_rounded, size: 16),
                    label: const Text('Upload Photo'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.cardBg,
                      foregroundColor: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 4),
                  const Text('PNG or JPG up to 5MB', style: TextStyle(color: AppColors.textMuted, fontSize: 11)),
                ],
              ),
            ],
          ),

          const SizedBox(height: 20),
          _TextFieldLabel(
            label: 'Full Name',
            controller: _nameController,
            hint: 'e.g. Alex Chen',
          ),
          const SizedBox(height: 14),
          _TextFieldLabel(
            label: 'Professional Headline',
            controller: _titleController,
            hint: 'e.g. Senior Flutter Developer',
          ),
          const SizedBox(height: 14),
          _TextFieldLabel(
            label: 'Bio / Executive Summary',
            controller: _bioController,
            hint: 'Brief summary of your achievements and background...',
            maxLines: 3,
          ),
        ],
      ),
    );
  }

  Widget _buildStep4SkillsAndProjects() {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Skills & Work Demos (Photos, Videos, URLs)',
            style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),
          const Text(
            'Core Skills:',
            style: TextStyle(color: AppColors.textSecondary, fontSize: 13, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              ..._skills.map((skill) => Chip(
                    label: Text(skill, style: const TextStyle(fontSize: 12, color: Colors.white)),
                    backgroundColor: AppColors.cardBg,
                    deleteIcon: const Icon(Icons.close, size: 14, color: AppColors.textMuted),
                    onDeleted: () => setState(() => _skills.remove(skill)),
                    side: const BorderSide(color: AppColors.cardBorder),
                  )),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _skillInputController,
                  style: const TextStyle(color: Colors.white),
                  decoration: const InputDecoration(
                    hintText: 'Add skill (e.g. Riverpod, Docker)',
                    hintStyle: TextStyle(color: AppColors.textMuted, fontSize: 13),
                    isDense: true,
                    border: OutlineInputBorder(),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              ElevatedButton(
                onPressed: () {
                  if (_skillInputController.text.trim().isNotEmpty) {
                    setState(() {
                      _skills.add(_skillInputController.text.trim());
                      _skillInputController.clear();
                    });
                  }
                },
                child: const Text('Add'),
              ),
            ],
          ),
          const SizedBox(height: 24),
          const Text(
            'Featured Work Showcase:',
            style: TextStyle(color: AppColors.textSecondary, fontSize: 13, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          _TextFieldLabel(
            label: 'Project Title',
            controller: _projectTitleController,
            hint: 'e.g. FinTrack Mobile App',
          ),
          const SizedBox(height: 10),
          _TextFieldLabel(
            label: 'Project Description',
            controller: _projectDescController,
            hint: 'What did you build and what was the impact?',
            maxLines: 2,
          ),
          const SizedBox(height: 10),
          _TextFieldLabel(
            label: 'Video Demo URL (YouTube / Vimeo / MP4)',
            controller: _projectVideoUrlController,
            hint: 'https://youtube.com/watch?v=...',
          ),
          const SizedBox(height: 10),
          _TextFieldLabel(
            label: 'Live Web / App Store URL',
            controller: _projectDemoUrlController,
            hint: 'https://yourproject.com',
          ),
        ],
      ),
    );
  }

  Widget _buildGeneratingState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: AppColors.primaryPurple.withOpacity(0.15),
              shape: BoxShape.circle,
            ),
            child: const CircularProgressIndicator(
              color: AppColors.primaryPurpleLight,
            ),
          ),
          const SizedBox(height: 24),
          const Text(
            'Showfolio AI is generating your portfolio...',
            style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Text(
            'Formatting AI story content & compiling $_selectedTemplate WebGL JSON...',
            style: const TextStyle(color: AppColors.textSecondary, fontSize: 13),
          ),
        ],
      ),
    );
  }

  Widget _buildStep5Success() {
    final slug = _nameController.text.toLowerCase().replaceAll(' ', '-');
    final portfolioUrl = 'https://showfolio.com/p/$slug';

    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          padding: const EdgeInsets.all(16),
          decoration: const BoxDecoration(
            color: AppColors.successGreen,
            shape: BoxShape.circle,
          ),
          child: const Icon(Icons.check, size: 36, color: Colors.black),
        ),
        const SizedBox(height: 16),
        const Text(
          'Portfolio Payment & Verification Complete!',
          style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 6),
        Text(
          'Theme: $_selectedTemplate • Domain: $_selectedIndustry',
          style: const TextStyle(color: AppColors.textSecondary, fontSize: 13),
        ),
        const SizedBox(height: 20),

        // Live Link Card
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
          decoration: BoxDecoration(
            color: AppColors.cardBg,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: AppColors.primaryPurpleLight),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.link_rounded, color: AppColors.primaryPurpleLight, size: 18),
              const SizedBox(width: 10),
              SelectableText(
                portfolioUrl,
                style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 15),
              ),
              const SizedBox(width: 10),
              IconButton(
                icon: const Icon(Icons.copy_rounded, color: AppColors.textMuted, size: 16),
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Portfolio URL copied to clipboard!')),
                  );
                },
              ),
            ],
          ),
        ),

        const SizedBox(height: 24),

        // Downloads Row
        Wrap(
          spacing: 12,
          runSpacing: 12,
          alignment: WrapAlignment.center,
          children: [
            ElevatedButton.icon(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Downloading HTML/CSS Standalone Portfolio ZIP...')),
                );
              },
              icon: const Icon(Icons.download_rounded, size: 16),
              label: const Text('Download HTML/CSS ZIP'),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primaryPurple,
              ),
            ),
            OutlinedButton.icon(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Generating AI PDF Resume...')),
                );
              },
              icon: const Icon(Icons.picture_as_pdf_rounded, size: 16),
              label: const Text('Export PDF Resume'),
              style: OutlinedButton.styleFrom(
                foregroundColor: Colors.white,
                side: const BorderSide(color: AppColors.cardBorder),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _TextFieldLabel extends StatelessWidget {
  final String label;
  final TextEditingController controller;
  final String hint;
  final int maxLines;

  const _TextFieldLabel({
    required this.label,
    required this.controller,
    required this.hint,
    this.maxLines = 1,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(color: AppColors.textSecondary, fontSize: 12, fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 6),
        TextField(
          controller: controller,
          maxLines: maxLines,
          style: const TextStyle(color: Colors.white, fontSize: 14),
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: const TextStyle(color: AppColors.textMuted, fontSize: 13),
            filled: true,
            fillColor: AppColors.cardBg,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(color: AppColors.cardBorder),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(color: AppColors.cardBorder),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(color: AppColors.primaryPurpleLight),
            ),
          ),
        ),
      ],
    );
  }
}
