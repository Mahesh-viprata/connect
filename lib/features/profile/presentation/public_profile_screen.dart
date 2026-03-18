import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_colors.dart';

class PublicProfileScreen extends StatelessWidget {
  final String userId;
  const PublicProfileScreen({super.key, required this.userId});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      body: Stack(
        children: [
          // Parallax Header
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            height: 500,
            child: Image.network(
              'https://images.unsplash.com/photo-1485846234645-a62644f84728?auto=format&fit=crop&q=80&w=1000',
              fit: BoxFit.cover,
            ),
          ),

          // Deep Overlays (Adjusted for Light theme)
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.white.withOpacity(0.2),
                    Colors.white.withOpacity(0.4),
                    AppColors.backgroundLight,
                  ],
                  stops: const [0, 0.4, 0.7],
                ),
              ),
            ),
          ),

          CustomScrollView(
            physics: const BouncingScrollPhysics(),
            slivers: [
              _buildAppBar(context),
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 150),
                      _buildProfileHero(),
                      const SizedBox(height: 40),
                      _buildCinematicHeader('SARAH JENKINS', 'CINEMATOGRAPHER'),
                      const SizedBox(height: 48),

                      // Action Buttons for Matches
                      _buildQuickActions(context),

                      const SizedBox(height: 48),
                      _buildGlassStats(),

                      const SizedBox(height: 40),
                      _buildSectionTitle('CREATIVE VISION'),
                      _buildBioText(
                        'Visual architect and light sculptor. Specializing in high-contrast cinematic portraiture and immersive docu-series. My work explores the intersection of human vulnerability and urban landscapes.',
                      ),

                      const SizedBox(height: 40),
                      _buildSectionTitle('CREATIVE DNA'),
                      _buildCreativeChips([
                        'Neo-Noir',
                        'Hyper-Realism',
                        'Minimalist',
                        'Urban',
                        'Deep Shadows',
                      ]),

                      const SizedBox(height: 40),
                      _buildSectionTitle('TOOLBOX & GEAR'),
                      _buildGearSection(),

                      const SizedBox(height: 40),
                      _buildSectionTitle('NOTABLE CREDITS'),
                      _buildCreditsTimeline(),

                      const SizedBox(height: 40),
                      _buildSectionTitle('AVAILABILITY & PRICING'),
                      _buildAvailabilitySection(),

                      const SizedBox(height: 40),
                      _buildSectionTitle('LATEST WORK'),
                      _buildPortfolioGrid(),

                      const SizedBox(height: 120),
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

  Widget _buildAppBar(BuildContext context) {
    return SliverAppBar(
      backgroundColor: Colors.transparent,
      leading: IconButton(
        icon: const Icon(Icons.arrow_back, color: AppColors.textPrimaryLight),
        onPressed: () => context.pop(),
      ),
      actions: [
        IconButton(
          icon: const Icon(
            Icons.share_outlined,
            color: AppColors.textPrimaryLight,
          ),
          onPressed: () {},
        ),
        IconButton(
          icon: const Icon(Icons.more_horiz, color: AppColors.textPrimaryLight),
          onPressed: () {},
        ),
        const SizedBox(width: 8),
      ],
    );
  }

  Widget _buildProfileHero() {
    return Center(
      child: Container(
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(color: AppColors.surfaceLight, width: 6),
          boxShadow: [
            BoxShadow(
              color: AppColors.primary.withOpacity(0.15),
              blurRadius: 50,
              spreadRadius: 2,
            ),
          ],
        ),
        child: CircleAvatar(
          radius: 70,
          backgroundImage: NetworkImage('https://i.pravatar.cc/300?img=32'),
        ),
      ).animate().scale(duration: 800.ms, curve: Curves.elasticOut),
    );
  }

  Widget _buildCinematicHeader(String name, String role) {
    return Center(
      child: Column(
        children: [
          Text(
            name,
            style: const TextStyle(
              color: AppColors.textPrimaryLight,
              fontSize: 36,
              fontWeight: FontWeight.w900,
              letterSpacing: 10,
              height: 1,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            role,
            style: const TextStyle(
              color: AppColors.primary,
              fontSize: 12,
              fontWeight: FontWeight.bold,
              letterSpacing: 4,
            ),
          ),
        ],
      ),
    ).animate().fadeIn(delay: 200.ms).moveY(begin: 20, end: 0);
  }

  Widget _buildQuickActions(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primary,
              padding: const EdgeInsets.symmetric(vertical: 20),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              elevation: 4,
              shadowColor: AppColors.primary.withOpacity(0.3),
            ),
            onPressed: () {},
            child: const Text(
              'COLLABORATE',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                letterSpacing: 2,
                color: Colors.white,
              ),
            ),
          ),
        ),
        const SizedBox(width: 16),
        Container(
          decoration: BoxDecoration(
            color: AppColors.surfaceLight,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: AppColors.border),
            boxShadow: [
              BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 10),
            ],
          ),
          child: IconButton(
            padding: const EdgeInsets.all(16),
            icon: const Icon(
              Icons.chat_bubble_outline,
              color: AppColors.textPrimaryLight,
            ),
            onPressed: () => context.push('/chat/user_32'),
          ),
        ),
      ],
    ).animate().fadeIn(delay: 300.ms).moveY(begin: 20, end: 0);
  }

  Widget _buildGlassStats() {
    return ClipRRect(
      borderRadius: BorderRadius.circular(24),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
        child: Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.5),
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: Colors.white.withOpacity(0.8)),
            boxShadow: [
              BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 20),
            ],
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildStat('98%', 'MATCH'),
              _buildStat('124', 'REVIEWS'),
              _buildStat('4.9', 'RATING'),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStat(String value, String label) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(
            color: AppColors.textPrimaryLight,
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: const TextStyle(
            color: AppColors.primary,
            fontSize: 9,
            fontWeight: FontWeight.w900,
            letterSpacing: 2,
          ),
        ),
      ],
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              color: AppColors.textSecondaryLight,
              fontSize: 11,
              fontWeight: FontWeight.bold,
              letterSpacing: 3,
            ),
          ),
          const SizedBox(height: 8),
          Container(width: 30, height: 2, color: AppColors.primary),
        ],
      ),
    );
  }

  Widget _buildBioText(String text) {
    return Text(
      text,
      style: TextStyle(
        color: AppColors.textPrimaryLight.withOpacity(0.7),
        fontSize: 16,
        height: 1.6,
        fontStyle: FontStyle.italic,
      ),
    );
  }

  Widget _buildCreativeChips(List<String> chips) {
    return Wrap(
      spacing: 12,
      runSpacing: 12,
      children: chips
          .map(
            (chip) => Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                color: AppColors.primary.withOpacity(0.1),
                borderRadius: BorderRadius.circular(30),
                border: Border.all(color: AppColors.primary.withOpacity(0.2)),
              ),
              child: Text(
                chip,
                style: const TextStyle(
                  color: AppColors.primary,
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          )
          .toList(),
    );
  }

  Widget _buildGearSection() {
    return Column(
      children: [
        _buildGearRow(
          Icons.camera_alt_outlined,
          'Primary Gear',
          'RED V-RAPTOR 8K, Cooke Anamorphic Lenses',
        ),
        _buildGearRow(
          Icons.lightbulb_outline,
          'Lighting Style',
          'Naturalistic, Motivated, High-Contrast',
        ),
      ],
    );
  }

  Widget _buildGearRow(IconData icon, String label, String details) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: AppColors.primary, size: 20),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: const TextStyle(
                    color: AppColors.textPrimaryLight,
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
                Text(
                  details,
                  style: TextStyle(
                    color: AppColors.textSecondaryLight.withOpacity(0.6),
                    fontSize: 13,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCreditsTimeline() {
    return Column(
      children: [
        _buildTimelineItem('Shadow Hunter (Feature)', 'Cinematographer'),
        _buildTimelineItem('Urban Echoes (Doc)', 'Director of Photography'),
        _buildTimelineItem('Vogue: Decades (Commercial)', 'Cinematographer'),
      ],
    );
  }

  Widget _buildTimelineItem(String project, String role) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.surfaceLight,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppColors.border),
          boxShadow: [
            BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 10),
          ],
        ),
        child: Row(
          children: [
            const Icon(
              Icons.movie_filter_outlined,
              color: AppColors.textSecondaryLight,
              size: 20,
            ),
            const SizedBox(width: 16),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  project,
                  style: const TextStyle(
                    color: AppColors.textPrimaryLight,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  role,
                  style: TextStyle(
                    color: AppColors.textSecondaryLight.withOpacity(0.6),
                    fontSize: 12,
                  ),
                ),
              ],
            ),
            const Spacer(),
            const Icon(
              Icons.arrow_forward_ios,
              color: AppColors.textSecondaryLight,
              size: 12,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAvailabilitySection() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.primary.withOpacity(0.05),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.primary.withOpacity(0.1)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'STATUS',
                style: TextStyle(
                  color: AppColors.textSecondaryLight.withOpacity(0.6),
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const Text(
                'TAKING PROJECTS',
                style: TextStyle(
                  color: AppColors.success,
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                ),
              ),
            ],
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                'EST. BUDGET',
                style: TextStyle(
                  color: AppColors.textSecondaryLight.withOpacity(0.6),
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const Text(
                '\$1.2K - \$5K',
                style: TextStyle(
                  color: AppColors.textPrimaryLight,
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildPortfolioGrid() {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
        childAspectRatio: 0.75,
      ),
      itemCount: 4,
      itemBuilder: (context, index) {
        return Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            image: DecorationImage(
              image: NetworkImage(
                'https://images.unsplash.com/photo-1485846234645-a62644f84728?auto=format&fit=crop&q=80&w=400',
              ),
              fit: BoxFit.cover,
            ),
          ),
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Colors.transparent, Colors.black.withOpacity(0.7)],
              ),
            ),
            padding: const EdgeInsets.all(12),
            alignment: Alignment.bottomLeft,
            child: const Column(
              mainAxisAlignment: MainAxisAlignment.end,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'PROJECT NAME',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
                  ),
                ),
                Text(
                  '2024',
                  style: TextStyle(color: Colors.white70, fontSize: 10),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
