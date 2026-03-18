import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_colors.dart';

class TasteMatchQuizScreen extends StatefulWidget {
  const TasteMatchQuizScreen({super.key});

  @override
  State<TasteMatchQuizScreen> createState() => _TasteMatchQuizScreenState();
}

class _TasteMatchQuizScreenState extends State<TasteMatchQuizScreen> {
  int _currentStep = 1;
  final int _totalSteps = 5;

  final List<String> _selectedInterests = [];
  final List<String> _interests = [
    'Direction',
    'Acting',
    'Scriptwriting',
    'Cinematography',
    'Editing',
    'Music Composition',
    'Sound Design',
    'VFX',
    'Production',
    'Animator',
  ];

  final List<String> _selectedGenres = [];
  final List<Map<String, dynamic>> _genres = [
    {'name': 'Action', 'icon': Icons.bolt_rounded},
    {'name': 'Comedy', 'icon': Icons.sentiment_satisfied_rounded},
    {'name': 'Horror', 'icon': Icons.cruelty_free_rounded},
    {'name': 'Drama', 'icon': Icons.masks_rounded},
    {'name': 'Sci-Fi', 'icon': Icons.rocket_launch_rounded},
    {'name': 'Thriller', 'icon': Icons.visibility_rounded},
  ];

  final List<String> _selectedInfluences = [];
  final List<Map<String, String>> _influences = [
    {'name': 'Christopher Nolan', 'style': 'Structure & Time'},
    {'name': 'Quentin Tarantino', 'style': 'Dialogue & Style'},
    {'name': 'Greta Gerwig', 'style': 'Emotional Depth'},
    {'name': 'Wes Anderson', 'style': 'Symmetry & Color'},
    {'name': 'Denis Villeneuve', 'style': 'Atmosphere & Scale'},
  ];

  void _nextStep() {
    if (_currentStep < _totalSteps) {
      setState(() => _currentStep++);
    } else {
      context.go('/home');
    }
  }

  void _previousStep() {
    if (_currentStep > 1) {
      setState(() => _currentStep--);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      body: Stack(
        children: [
          // Premium ambient background (Cool Light version)
          Positioned(
            top: -150,
            right: -100,
            child: Container(
              width: 400,
              height: 400,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.primary.withOpacity(0.04),
              ),
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 100, sigmaY: 100),
                child: Container(color: Colors.transparent),
              ),
            ),
          ).animate().fadeIn(duration: 2.seconds),

          SafeArea(
            child: Column(
              children: [
                _buildProgressBar(),
                Expanded(
                  child: AnimatedSwitcher(
                    duration: 400.ms,
                    switchInCurve: Curves.easeOutCubic,
                    switchOutCurve: Curves.easeInCubic,
                    transitionBuilder: (child, animation) {
                      return FadeTransition(
                        opacity: animation,
                        child: SlideTransition(
                          position: Tween<Offset>(
                            begin: const Offset(0.04, 0),
                            end: Offset.zero,
                          ).animate(animation),
                          child: child,
                        ),
                      );
                    },
                    child: _buildStepContent(),
                  ),
                ),
                _buildActionArea(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProgressBar() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(32, 24, 32, 0),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'STEP $_currentStep OF $_totalSteps',
                style: const TextStyle(
                  color: AppColors.textPrimaryLight,
                  fontWeight: FontWeight.w900,
                  letterSpacing: 2,
                  fontSize: 10,
                ),
              ),
              GestureDetector(
                onTap: () => context.go('/home'),
                child: Text(
                  'EXIT',
                  style: TextStyle(
                    color: AppColors.textSecondaryLight.withOpacity(0.5),
                    fontWeight: FontWeight.w900,
                    letterSpacing: 1,
                    fontSize: 10,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: LinearProgressIndicator(
              value: _currentStep / _totalSteps,
              backgroundColor: AppColors.primary.withOpacity(0.05),
              valueColor: const AlwaysStoppedAnimation<Color>(
                AppColors.primary,
              ),
              minHeight: 2,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActionArea() {
    return Padding(
      padding: const EdgeInsets.all(32.0),
      child: Row(
        children: [
          if (_currentStep > 1)
            Container(
              margin: const EdgeInsets.only(right: 16),
              decoration: BoxDecoration(
                color: AppColors.surfaceLight,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: AppColors.border),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.02),
                    blurRadius: 10,
                  ),
                ],
              ),
              child: IconButton(
                icon: const Icon(
                  Icons.arrow_back_rounded,
                  color: AppColors.textPrimaryLight,
                  size: 20,
                ),
                onPressed: _previousStep,
              ),
            ),
          Expanded(
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                minimumSize: const Size(double.infinity, 64),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                elevation: 4,
                shadowColor: AppColors.primary.withOpacity(0.3),
              ),
              onPressed: _nextStep,
              child: const Text(
                'CONTINUE',
                style: TextStyle(
                  fontWeight: FontWeight.w900,
                  letterSpacing: 2,
                  fontSize: 13,
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStepContent() {
    switch (_currentStep) {
      case 1:
        return _buildInterestsStep();
      case 2:
        return _buildGenresStep();
      case 3:
        return _buildInfluencesStep();
      case 4:
        return _buildTechStep();
      case 5:
        return _buildVibeStep();
      default:
        return Container();
    }
  }

  Widget _buildInterestsStep() {
    return _buildStepBase(
      'SELECT YOUR\nDOMAINS',
      'Identify the craft that defines your creative identity.',
      Wrap(
        spacing: 12,
        runSpacing: 12,
        children: _interests.map((interest) {
          final isSelected = _selectedInterests.contains(interest);
          return GestureDetector(
            onTap: () => setState(
              () => isSelected
                  ? _selectedInterests.remove(interest)
                  : _selectedInterests.add(interest),
            ),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
              decoration: BoxDecoration(
                color: isSelected ? AppColors.primary : AppColors.surfaceLight,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: isSelected ? AppColors.primary : AppColors.border,
                ),
                boxShadow: [
                  if (!isSelected)
                    BoxShadow(
                      color: Colors.black.withOpacity(0.02),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                ],
              ),
              child: Text(
                interest.toUpperCase(),
                style: TextStyle(
                  color: isSelected
                      ? Colors.white
                      : AppColors.textPrimaryLight.withOpacity(0.5),
                  fontSize: 11,
                  fontWeight: FontWeight.w900,
                  letterSpacing: 1.5,
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildGenresStep() {
    return _buildStepBase(
      'GENRE\nPREFERENCES',
      'Define the narrative styles that resonate with your vision.',
      GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
          childAspectRatio: 1.3,
        ),
        itemCount: _genres.length,
        itemBuilder: (context, index) {
          final genre = _genres[index];
          final isSelected = _selectedGenres.contains(genre['name']);
          return GestureDetector(
            onTap: () => setState(
              () => isSelected
                  ? _selectedGenres.remove(genre['name'])
                  : _selectedGenres.add(genre['name']),
            ),
            child: Container(
              decoration: BoxDecoration(
                color: isSelected ? AppColors.primary : AppColors.surfaceLight,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: isSelected ? AppColors.primary : AppColors.border,
                ),
                boxShadow: [
                  if (!isSelected)
                    BoxShadow(
                      color: Colors.black.withOpacity(0.02),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                ],
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    genre['icon'],
                    color: isSelected ? Colors.white : AppColors.primary,
                    size: 28,
                  ),
                  const SizedBox(height: 12),
                  Text(
                    genre['name'].toUpperCase(),
                    style: TextStyle(
                      color: isSelected
                          ? Colors.white
                          : AppColors.textPrimaryLight.withOpacity(0.6),
                      fontSize: 10,
                      fontWeight: FontWeight.w900,
                      letterSpacing: 2,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildInfluencesStep() {
    return _buildStepBase(
      'CREATIVE\nINFLUENCES',
      'Select the masters who have shaped your aesthetic.',
      Column(
        children: _influences.map((influence) {
          final isSelected = _selectedInfluences.contains(influence['name']);
          return Container(
            margin: const EdgeInsets.only(bottom: 12),
            decoration: BoxDecoration(
              color: isSelected
                  ? AppColors.primary.withOpacity(0.08)
                  : AppColors.surfaceLight,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: isSelected ? AppColors.primary : AppColors.border,
              ),
              boxShadow: [
                if (!isSelected)
                  BoxShadow(
                    color: Colors.black.withOpacity(0.02),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
              ],
            ),
            child: ListTile(
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 20,
                vertical: 8,
              ),
              onTap: () => setState(
                () => isSelected
                    ? _selectedInfluences.remove(influence['name']!)
                    : _selectedInfluences.add(influence['name']!),
              ),
              leading: Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: AppColors.backgroundLight,
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.person_rounded,
                  color: AppColors.textSecondaryLight,
                  size: 20,
                ),
              ),
              title: Text(
                influence['name']!,
                style: const TextStyle(
                  color: AppColors.textPrimaryLight,
                  fontWeight: FontWeight.w800,
                  fontSize: 14,
                ),
              ),
              subtitle: Text(
                influence['style']!,
                style: TextStyle(
                  color: AppColors.textSecondaryLight.withOpacity(0.6),
                  fontSize: 11,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 0.5,
                ),
              ),
              trailing: isSelected
                  ? const Icon(
                      Icons.check_circle_rounded,
                      color: AppColors.primary,
                    )
                  : null,
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildTechStep() {
    return _buildStepBase(
      'TECHNICAL\nMASTERY',
      'Detail your proficiency with professional tools.',
      Column(
        children: [
          _buildTechItem('RED DIGITAL CINEMA', true),
          _buildTechItem('DAVINCI RESOLVE STUDIO', false),
          _buildTechItem('ADOBE PREMIERE PRO', true),
          _buildTechItem('UNREAL ENGINE 5', false),
        ],
      ),
    );
  }

  Widget _buildTechItem(String label, bool isSelected) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
      decoration: BoxDecoration(
        color: isSelected
            ? AppColors.primary.withOpacity(0.05)
            : AppColors.surfaceLight,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isSelected ? AppColors.primary : AppColors.border,
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              color: isSelected
                  ? AppColors.textPrimaryLight
                  : AppColors.textPrimaryLight.withOpacity(0.3),
              fontWeight: FontWeight.w800,
              fontSize: 12,
              letterSpacing: 1,
            ),
          ),
          if (isSelected)
            const Icon(
              Icons.verified_rounded,
              color: AppColors.primary,
              size: 16,
            ),
        ],
      ),
    );
  }

  Widget _buildVibeStep() {
    return _buildStepBase(
      'PRODUCTION\nECOSYSTEM',
      'Determine the environment where your creativity thrives.',
      Column(
        children: [
          _buildVibeCard(
            'INDIE PRODUCTION',
            'Agile, raw, and intimate.',
            Icons.movie_filter_rounded,
            true,
          ),
          _buildVibeCard(
            'STUDIO STAGES',
            'Polished, grand, and systematic.',
            Icons.apartment_rounded,
            false,
          ),
          _buildVibeCard(
            'VIRTUAL PRODUCTION',
            'Cutting-edge, digital, and boundless.',
            Icons.rocket_rounded,
            false,
          ),
        ],
      ),
    );
  }

  Widget _buildVibeCard(
    String title,
    String desc,
    IconData icon,
    bool isSelected,
  ) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: isSelected
            ? AppColors.primary.withOpacity(0.05)
            : AppColors.surfaceLight,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: isSelected ? AppColors.primary : AppColors.border,
        ),
        boxShadow: [
          if (!isSelected)
            BoxShadow(
              color: Colors.black.withOpacity(0.02),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
        ],
      ),
      child: Row(
        children: [
          Icon(
            icon,
            color: isSelected
                ? AppColors.primary
                : AppColors.textSecondaryLight.withOpacity(0.4),
            size: 36,
          ),
          const SizedBox(width: 24),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: AppColors.textPrimaryLight,
                    fontWeight: FontWeight.w900,
                    fontSize: 15,
                    letterSpacing: -0.5,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  desc,
                  style: TextStyle(
                    color: AppColors.textSecondaryLight.withOpacity(0.6),
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStepBase(String title, String subtitle, Widget content) {
    return SingleChildScrollView(
      key: ValueKey(_currentStep),
      padding: const EdgeInsets.symmetric(horizontal: 32),
      physics: const BouncingScrollPhysics(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 48),
          Text(
            title,
            style: const TextStyle(
              color: AppColors.textPrimaryLight,
              fontSize: 38,
              fontWeight: FontWeight.w900,
              height: 1.0,
              letterSpacing: -2,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            subtitle,
            style: TextStyle(
              color: AppColors.textSecondaryLight.withOpacity(0.6),
              fontSize: 15,
              height: 1.5,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 56),
          content,
        ],
      ),
    ).animate().fadeIn(duration: 400.ms).moveY(begin: 10, end: 0);
  }
}
