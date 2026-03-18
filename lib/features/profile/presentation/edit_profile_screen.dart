import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_colors.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  // Controllers
  final _nameController = TextEditingController(text: 'Alex Rivers');
  final _roleController = TextEditingController(text: 'Creative Director');
  final _bioController = TextEditingController(
    text:
        'Award-winning film director and visual storyteller based in Los Angeles. Passionate about blending high-concept sci-fi narratives with raw, character-driven emotional arcs.',
  );
  final _availableDateController = TextEditingController(text: 'MAY 15, 2024');
  final _rateController = TextEditingController(text: '850');

  // Creative DNA chips
  List<String> _creativeDNA = [
    'Sci-Fi',
    'Thriller',
    'Cyberpunk',
    'Film Noir',
    'Minimalism',
  ];
  final _chipController = TextEditingController();

  // Gear entries
  final _cameraController = TextEditingController(
    text: 'ARRI Alexa Mini, Sony A7S III',
  );
  final _softwareController = TextEditingController(
    text: 'DaVinci Resolve, Adobe Premiere Pro, Unreal Engine',
  );
  final _lightingController = TextEditingController(
    text: 'Aputure 1200d, Litepanels Gemini',
  );

  // Credits
  List<Map<String, String>> _credits = [
    {'year': '2024', 'project': 'The Neon Void', 'role': 'Director'},
    {'year': '2023', 'project': 'Midnight in Kyoto', 'role': 'Cinematographer'},
    {'year': '2022', 'project': 'Echoes of Tomorrow', 'role': 'VFX Supervisor'},
  ];

  bool _isSaving = false;

  @override
  void dispose() {
    _nameController.dispose();
    _roleController.dispose();
    _bioController.dispose();
    _availableDateController.dispose();
    _rateController.dispose();
    _chipController.dispose();
    _cameraController.dispose();
    _softwareController.dispose();
    _lightingController.dispose();
    super.dispose();
  }

  void _showSaveAnimation() {
    setState(() => _isSaving = true);
    Future.delayed(const Duration(milliseconds: 800), () {
      if (mounted) {
        setState(() => _isSaving = false);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: const Row(
              children: [
                Icon(Icons.check_circle_rounded, color: Colors.white, size: 20),
                SizedBox(width: 10),
                Text(
                  'Profile updated successfully!',
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),
              ],
            ),
            backgroundColor: AppColors.success,
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            margin: const EdgeInsets.all(16),
          ),
        );
        context.pop();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      body: Stack(
        children: [
          // Ambient glow (Optimized: Using RadialGradient instead of BackdropFilter)
          Positioned(
            top: -100,
            left: -80,
            child: Container(
              width: 350,
              height: 350,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    AppColors.coolTeal.withOpacity(0.08),
                    AppColors.coolTeal.withOpacity(0),
                  ],
                ),
              ),
            ),
          ),

          CustomScrollView(
            physics: const BouncingScrollPhysics(),
            slivers: [
              _buildSliverAppBar(),
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Column(
                    children: [
                      const SizedBox(height: 8),
                      _buildPhotoSection(),
                      const SizedBox(height: 32),
                      _buildBasicInfoSection(),
                      const SizedBox(height: 24),
                      _buildBioSection(),
                      const SizedBox(height: 24),
                      _buildCreativeDNASection(),
                      const SizedBox(height: 24),
                      _buildGearSection(),
                      const SizedBox(height: 24),
                      _buildCreditsSection(),
                      const SizedBox(height: 24),
                      _buildAvailabilitySection(),
                      const SizedBox(height: 40),
                      _buildSaveButton(),
                      const SizedBox(height: 40),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // ─── APP BAR ───────────────────────────────────

  Widget _buildSliverAppBar() {
    return SliverAppBar(
      backgroundColor: AppColors.backgroundLight.withOpacity(0.9),
      elevation: 0,
      pinned: true,
      leading: Padding(
        padding: const EdgeInsets.only(left: 8),
        child: IconButton(
          icon: Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: AppColors.surfaceLight,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.04),
                  blurRadius: 10,
                ),
              ],
            ),
            child: const Icon(
              Icons.arrow_back_ios_new_rounded,
              color: AppColors.textPrimaryLight,
              size: 18,
            ),
          ),
          onPressed: () => context.pop(),
        ),
      ),
      centerTitle: true,
      title: const Text(
        'Edit Profile',
        style: TextStyle(
          color: AppColors.textPrimaryLight,
          fontWeight: FontWeight.w800,
          fontSize: 18,
          letterSpacing: -0.3,
        ),
      ),
    );
  }

  // ─── SECTION HEADER ────────────────────────────

  Widget _buildSectionHeader(String title, IconData icon) {
    return Padding(
      padding: const EdgeInsets.only(left: 4, bottom: 12),
      child: Row(
        children: [
          Icon(icon, color: AppColors.primary, size: 16),
          const SizedBox(width: 8),
          Text(
            title.toUpperCase(),
            style: TextStyle(
              color: AppColors.textSecondaryLight.withOpacity(0.5),
              fontSize: 11,
              fontWeight: FontWeight.w800,
              letterSpacing: 2,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCard({required Widget child}) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.surfaceLight,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.border.withOpacity(0.4)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.025),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: child,
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    int maxLines = 1,
    TextInputType? keyboardType,
    String? prefix,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            color: AppColors.textSecondaryLight.withOpacity(0.6),
            fontSize: 12,
            fontWeight: FontWeight.w700,
            letterSpacing: 0.5,
          ),
        ),
        const SizedBox(height: 8),
        TextField(
          controller: controller,
          maxLines: maxLines,
          keyboardType: keyboardType,
          style: const TextStyle(
            color: AppColors.textPrimaryLight,
            fontSize: 15,
            fontWeight: FontWeight.w500,
          ),
          decoration: InputDecoration(
            prefixText: prefix,
            prefixStyle: const TextStyle(
              color: AppColors.textPrimaryLight,
              fontSize: 15,
              fontWeight: FontWeight.w600,
            ),
            filled: true,
            fillColor: AppColors.backgroundLight,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 14,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: BorderSide(color: AppColors.border.withOpacity(0.3)),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: BorderSide(color: AppColors.border.withOpacity(0.3)),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: const BorderSide(
                color: AppColors.primary,
                width: 1.5,
              ),
            ),
          ),
        ),
      ],
    );
  }

  // ─── PHOTO SECTION ─────────────────────────────

  Widget _buildPhotoSection() {
    return Column(
      children: [
        // Cover photo
        ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: Stack(
            children: [
              Container(
                height: 140,
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  image: const DecorationImage(
                    image: NetworkImage(
                      'https://images.unsplash.com/photo-1492691527719-9d1e07e534b4?auto=format&fit=crop&q=80&w=1000',
                    ),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              Positioned.fill(
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.black.withOpacity(0.25),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Center(
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                          color: Colors.white.withOpacity(0.3),
                        ),
                      ),
                      child: const Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.camera_alt_rounded,
                            color: Colors.white,
                            size: 18,
                          ),
                          SizedBox(width: 8),
                          Text(
                            'Change Cover',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),

        // Profile photo overlapping cover
        Transform.translate(
          offset: const Offset(0, -40),
          child: Stack(
            alignment: Alignment.bottomRight,
            children: [
              Container(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: AppColors.surfaceLight, width: 4),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.primary.withOpacity(0.1),
                      blurRadius: 20,
                      spreadRadius: 2,
                    ),
                  ],
                ),
                child: const CircleAvatar(
                  radius: 50,
                  backgroundImage: NetworkImage(
                    'https://i.pravatar.cc/300?img=12',
                  ),
                ),
              ),
              Positioned(
                bottom: 2,
                right: 2,
                child: GestureDetector(
                  onTap: () {},
                  child: Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      gradient: AppColors.primaryGradient,
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: AppColors.surfaceLight,
                        width: 2,
                      ),
                    ),
                    child: const Icon(
                      Icons.camera_alt_rounded,
                      color: Colors.white,
                      size: 16,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    ).animate().fadeIn(duration: 200.ms);
  }

  // ─── BASIC INFO ────────────────────────────────

  Widget _buildBasicInfoSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionHeader('Basic Info', Icons.person_outline_rounded),
        _buildCard(
          child: Column(
            children: [
              _buildTextField(controller: _nameController, label: 'Full Name'),
              const SizedBox(height: 18),
              _buildTextField(
                controller: _roleController,
                label: 'Title / Role',
              ),
            ],
          ),
        ),
      ],
    ).animate().fadeIn(duration: 200.ms).moveY(begin: 5, end: 0);
  }

  // ─── BIO ───────────────────────────────────────

  Widget _buildBioSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionHeader('The Vision', Icons.auto_awesome_rounded),
        _buildCard(
          child: _buildTextField(
            controller: _bioController,
            label: 'Bio',
            maxLines: 5,
          ),
        ),
      ],
    ).animate().fadeIn(delay: 20.ms, duration: 200.ms).moveY(begin: 5, end: 0);
  }

  // ─── CREATIVE DNA ──────────────────────────────

  Widget _buildCreativeDNASection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionHeader('Creative DNA', Icons.palette_outlined),
        _buildCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Wrap(
                spacing: 10,
                runSpacing: 10,
                children: [
                  ..._creativeDNA.map(
                    (chip) => Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.primary.withOpacity(0.08),
                        borderRadius: BorderRadius.circular(30),
                        border: Border.all(
                          color: AppColors.primary.withOpacity(0.15),
                        ),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            chip,
                            style: const TextStyle(
                              color: AppColors.primary,
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(width: 6),
                          GestureDetector(
                            onTap: () {
                              setState(() => _creativeDNA.remove(chip));
                            },
                            child: Icon(
                              Icons.close_rounded,
                              color: AppColors.primary.withOpacity(0.5),
                              size: 16,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _chipController,
                      style: const TextStyle(
                        color: AppColors.textPrimaryLight,
                        fontSize: 14,
                      ),
                      decoration: InputDecoration(
                        hintText: 'Add a genre or style...',
                        hintStyle: TextStyle(
                          color: AppColors.textSecondaryLight.withOpacity(0.4),
                          fontSize: 14,
                        ),
                        filled: true,
                        fillColor: AppColors.backgroundLight,
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 12,
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(14),
                          borderSide: BorderSide(
                            color: AppColors.border.withOpacity(0.3),
                          ),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(14),
                          borderSide: BorderSide(
                            color: AppColors.border.withOpacity(0.3),
                          ),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(14),
                          borderSide: const BorderSide(
                            color: AppColors.primary,
                            width: 1.5,
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  GestureDetector(
                    onTap: () {
                      final text = _chipController.text.trim();
                      if (text.isNotEmpty && !_creativeDNA.contains(text)) {
                        setState(() {
                          _creativeDNA.add(text);
                          _chipController.clear();
                        });
                      }
                    },
                    child: Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        gradient: AppColors.primaryGradient,
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: const Icon(
                        Icons.add_rounded,
                        color: Colors.white,
                        size: 22,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    ).animate().fadeIn(delay: 40.ms, duration: 200.ms).moveY(begin: 5, end: 0);
  }

  // ─── GEAR ──────────────────────────────────────

  Widget _buildGearSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionHeader('Toolbox & Gear', Icons.build_circle_outlined),
        _buildCard(
          child: Column(
            children: [
              _buildGearField(
                icon: Icons.camera_alt_outlined,
                label: 'Camera',
                controller: _cameraController,
              ),
              const SizedBox(height: 18),
              _buildGearField(
                icon: Icons.laptop_outlined,
                label: 'Software',
                controller: _softwareController,
              ),
              const SizedBox(height: 18),
              _buildGearField(
                icon: Icons.lightbulb_outline,
                label: 'Lighting',
                controller: _lightingController,
              ),
            ],
          ),
        ),
      ],
    ).animate().fadeIn(delay: 60.ms, duration: 200.ms).moveY(begin: 5, end: 0);
  }

  Widget _buildGearField({
    required IconData icon,
    required String label,
    required TextEditingController controller,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          margin: const EdgeInsets.only(top: 22),
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: AppColors.primary.withOpacity(0.08),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(icon, color: AppColors.primary, size: 18),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _buildTextField(controller: controller, label: label),
        ),
      ],
    );
  }

  // ─── CREDITS ───────────────────────────────────

  Widget _buildCreditsSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionHeader('Credits & Timeline', Icons.movie_filter_outlined),
        _buildCard(
          child: Column(
            children: [
              ..._credits.asMap().entries.map((entry) {
                final idx = entry.key;
                final credit = entry.value;
                return Padding(
                  padding: EdgeInsets.only(
                    bottom: idx < _credits.length - 1 ? 16 : 0,
                  ),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          // Timeline dot
                          Container(
                            width: 10,
                            height: 10,
                            decoration: BoxDecoration(
                              color: AppColors.primary,
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: AppColors.primary.withOpacity(0.2),
                                width: 2,
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          // Year
                          SizedBox(
                            width: 50,
                            child: Text(
                              credit['year']!,
                              style: const TextStyle(
                                color: AppColors.primary,
                                fontWeight: FontWeight.w800,
                                fontSize: 14,
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          // Project & Role
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  credit['project']!,
                                  style: const TextStyle(
                                    color: AppColors.textPrimaryLight,
                                    fontWeight: FontWeight.w600,
                                    fontSize: 14,
                                  ),
                                ),
                                Text(
                                  credit['role']!,
                                  style: TextStyle(
                                    color: AppColors.textSecondaryLight
                                        .withOpacity(0.6),
                                    fontSize: 12,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          // Delete
                          GestureDetector(
                            onTap: () {
                              setState(() => _credits.removeAt(idx));
                            },
                            child: Icon(
                              Icons.remove_circle_outline_rounded,
                              color: AppColors.error.withOpacity(0.5),
                              size: 20,
                            ),
                          ),
                        ],
                      ),
                      if (idx < _credits.length - 1)
                        Padding(
                          padding: const EdgeInsets.only(left: 5),
                          child: Align(
                            alignment: Alignment.topLeft,
                            child: Container(
                              width: 1,
                              height: 16,
                              color: AppColors.primary.withOpacity(0.15),
                            ),
                          ),
                        ),
                    ],
                  ),
                );
              }),
              const SizedBox(height: 16),
              _buildAddButton('Add Credit', () {
                setState(() {
                  _credits.add({
                    'year': '2024',
                    'project': 'New Project',
                    'role': 'Role',
                  });
                });
              }),
            ],
          ),
        ),
      ],
    ).animate().fadeIn(delay: 80.ms, duration: 200.ms).moveY(begin: 5, end: 0);
  }

  Widget _buildAddButton(String label, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: AppColors.primary.withOpacity(0.2),
            width: 1.5,
          ),
          color: AppColors.primary.withOpacity(0.03),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.add_circle_outline_rounded,
              color: AppColors.primary.withOpacity(0.6),
              size: 18,
            ),
            const SizedBox(width: 8),
            Text(
              label,
              style: TextStyle(
                color: AppColors.primary.withOpacity(0.7),
                fontWeight: FontWeight.w700,
                fontSize: 13,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ─── AVAILABILITY ──────────────────────────────

  Widget _buildAvailabilitySection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionHeader(
          'Availability & Rates',
          Icons.calendar_today_rounded,
        ),
        _buildCard(
          child: Row(
            children: [
              Expanded(
                child: _buildTextField(
                  controller: _availableDateController,
                  label: 'Next Available',
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: _buildTextField(
                  controller: _rateController,
                  label: 'Day Rate',
                  keyboardType: TextInputType.number,
                  prefix: '\$ ',
                ),
              ),
            ],
          ),
        ),
      ],
    ).animate().fadeIn(delay: 100.ms, duration: 200.ms).moveY(begin: 5, end: 0);
  }

  // ─── SAVE BUTTON ───────────────────────────────

  Widget _buildSaveButton() {
    return GestureDetector(
      onTap: _isSaving ? null : _showSaveAnimation,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 18),
        decoration: BoxDecoration(
          gradient: _isSaving ? null : AppColors.primaryGradient,
          color: _isSaving ? AppColors.primary.withOpacity(0.5) : null,
          borderRadius: BorderRadius.circular(18),
          boxShadow: [
            BoxShadow(
              color: AppColors.primary.withOpacity(0.25),
              blurRadius: 20,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Center(
          child: _isSaving
              ? const SizedBox(
                  width: 22,
                  height: 22,
                  child: CircularProgressIndicator(
                    color: Colors.white,
                    strokeWidth: 2.5,
                  ),
                )
              : const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.check_circle_rounded,
                      color: Colors.white,
                      size: 20,
                    ),
                    SizedBox(width: 10),
                    Text(
                      'Save Changes',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w800,
                        fontSize: 16,
                        letterSpacing: 0.3,
                      ),
                    ),
                  ],
                ),
        ),
      ),
    ).animate().fadeIn(delay: 120.ms, duration: 200.ms);
  }
}
