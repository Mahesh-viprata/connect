import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_colors.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  // Notification toggle states
  bool _pushNotifications = true;
  bool _messageNotifications = true;
  bool _collabNotifications = false;
  bool _emailDigest = false;

  // Privacy toggle states
  bool _profilePublic = true;
  bool _showOnlineStatus = true;

  void _showLogoutDialog() {
    showDialog(
      context: context,
      builder: (ctx) => Dialog(
        backgroundColor: Colors.transparent,
        child: Container(
          padding: const EdgeInsets.all(28),
          decoration: BoxDecoration(
            color: AppColors.surfaceLight,
            borderRadius: BorderRadius.circular(24),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.08),
                blurRadius: 40,
                offset: const Offset(0, 16),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppColors.error.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.logout_rounded,
                  color: AppColors.error,
                  size: 32,
                ),
              ),
              const SizedBox(height: 20),
              const Text(
                'Sign Out',
                style: TextStyle(
                  color: AppColors.textPrimaryLight,
                  fontSize: 20,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Are you sure you want to sign out?\nYou can always sign back in.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: AppColors.textSecondaryLight.withOpacity(0.7),
                  fontSize: 14,
                  height: 1.5,
                ),
              ),
              const SizedBox(height: 28),
              Row(
                children: [
                  Expanded(
                    child: TextButton(
                      onPressed: () => Navigator.pop(ctx),
                      style: TextButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                          side: BorderSide(
                            color: AppColors.border.withOpacity(0.5),
                          ),
                        ),
                      ),
                      child: const Text(
                        'Cancel',
                        style: TextStyle(
                          color: AppColors.textSecondaryLight,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () => context.go('/login'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.error,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                        elevation: 0,
                      ),
                      child: const Text(
                        'Sign Out',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      body: Stack(
        children: [
          // Ambient background glow (Optimized: Using RepaintBoundary and RadialGradient)
          RepaintBoundary(
            child: Stack(
              children: [
                Positioned(
                  top: -120,
                  right: -100,
                  child: Container(
                    width: 400,
                    height: 400,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: RadialGradient(
                        colors: [
                          AppColors.primary.withOpacity(0.08),
                          AppColors.primary.withOpacity(0),
                        ],
                      ),
                    ),
                  ),
                ),
                Positioned(
                  bottom: 100,
                  left: -120,
                  child: Container(
                    width: 350,
                    height: 350,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: RadialGradient(
                        colors: [
                          AppColors.coolTeal.withOpacity(0.06),
                          AppColors.coolTeal.withOpacity(0),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Main content
          RepaintBoundary(
            child: CustomScrollView(
              physics: const BouncingScrollPhysics(),
              slivers: [
                _buildSliverAppBar(),
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Column(
                      children: [
                        const SizedBox(height: 8),
                        _buildProfileCard(),
                        const SizedBox(height: 32),
                        _buildAccountSection(),
                        const SizedBox(height: 24),
                        _buildPreferencesSection(),
                        const SizedBox(height: 24),
                        _buildNotificationsSection(),
                        const SizedBox(height: 24),
                        _buildPrivacySection(),
                        const SizedBox(height: 24),
                        _buildSupportSection(),
                        const SizedBox(height: 40),
                        _buildLogoutButton(),
                        const SizedBox(height: 16),
                        _buildDeleteAccount(),
                        const SizedBox(height: 24),
                        _buildAppVersion(),
                        const SizedBox(height: 40),
                      ],
                    ),
                  ),
                ),
              ],
            ),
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
        'Settings',
        style: TextStyle(
          color: AppColors.textPrimaryLight,
          fontWeight: FontWeight.w800,
          fontSize: 18,
          letterSpacing: -0.3,
        ),
      ),
    );
  }

  // ─── PROFILE CARD ─────────────────────────────

  Widget _buildProfileCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(
          0.9,
        ), // Increased opacity to maintain "glass" look without blur
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Colors.white),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withOpacity(0.08),
            blurRadius: 20,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          // Avatar
          Container(
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: AppColors.primary.withOpacity(0.15),
                width: 2,
              ),
              boxShadow: [
                BoxShadow(
                  color: AppColors.primary.withOpacity(0.1),
                  blurRadius: 20,
                  spreadRadius: 2,
                ),
              ],
            ),
            child: const CircleAvatar(
              radius: 32,
              backgroundImage: NetworkImage('https://i.pravatar.cc/300?img=12'),
            ),
          ),
          const SizedBox(width: 16),
          // Info
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Alex Rivers',
                  style: TextStyle(
                    color: AppColors.textPrimaryLight,
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                    letterSpacing: -0.3,
                  ),
                ),
                const SizedBox(height: 2),
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        gradient: AppColors.primaryGradient,
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: const Text(
                        'PRO',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 9,
                          fontWeight: FontWeight.w900,
                          letterSpacing: 1.5,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      'Creative Director',
                      style: TextStyle(
                        color: AppColors.textSecondaryLight.withOpacity(0.7),
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          // Edit button
          GestureDetector(
            onTap: () => context.push('/edit-profile'),
            child: Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: AppColors.primary.withOpacity(0.08),
                borderRadius: BorderRadius.circular(14),
              ),
              child: const Icon(
                Icons.edit_rounded,
                color: AppColors.primary,
                size: 20,
              ),
            ),
          ),
        ],
      ),
    ).animate().fadeIn(duration: 200.ms);
  }

  // ─── SECTION BUILDER ──────────────────────────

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

  Widget _buildSettingsCard({required List<Widget> children}) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surfaceLight,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.border.withOpacity(0.4)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.02),
            blurRadius: 15,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(children: children),
    );
  }

  Widget _buildNavTile({
    required IconData icon,
    required String title,
    String? subtitle,
    Color? iconColor,
    VoidCallback? onTap,
    Widget? trailing,
    bool isFirst = false,
    bool isLast = false,
  }) {
    return InkWell(
      onTap: onTap ?? () {},
      borderRadius: BorderRadius.vertical(
        top: isFirst ? const Radius.circular(20) : Radius.zero,
        bottom: isLast ? const Radius.circular(20) : Radius.zero,
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 15),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: (iconColor ?? AppColors.primary).withOpacity(0.08),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(
                icon,
                color: iconColor ?? AppColors.primary,
                size: 20,
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      color: AppColors.textPrimaryLight,
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  if (subtitle != null) ...[
                    const SizedBox(height: 2),
                    Text(
                      subtitle,
                      style: TextStyle(
                        color: AppColors.textSecondaryLight.withOpacity(0.6),
                        fontSize: 12,
                      ),
                    ),
                  ],
                ],
              ),
            ),
            trailing ??
                Icon(
                  Icons.chevron_right_rounded,
                  color: AppColors.textSecondaryLight.withOpacity(0.3),
                  size: 22,
                ),
          ],
        ),
      ),
    );
  }

  Widget _buildDivider() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 18),
      child: Divider(height: 1, color: AppColors.divider.withOpacity(0.8)),
    );
  }

  Widget _buildSwitchTile({
    required IconData icon,
    required String title,
    String? subtitle,
    required bool value,
    required ValueChanged<bool> onChanged,
    Color? iconColor,
    bool isFirst = false,
    bool isLast = false,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: (iconColor ?? AppColors.primary).withOpacity(0.08),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: iconColor ?? AppColors.primary, size: 20),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: AppColors.textPrimaryLight,
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                if (subtitle != null) ...[
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: TextStyle(
                      color: AppColors.textSecondaryLight.withOpacity(0.6),
                      fontSize: 12,
                    ),
                  ),
                ],
              ],
            ),
          ),
          CupertinoSwitch(
            value: value,
            activeTrackColor: AppColors.primary,
            onChanged: onChanged,
          ),
        ],
      ),
    );
  }

  // ─── SECTIONS ─────────────────────────────────

  Widget _buildAccountSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionHeader('Account', Icons.person_outline_rounded),
        _buildSettingsCard(
          children: [
            _buildNavTile(
              icon: Icons.person_rounded,
              title: 'Edit Profile',
              subtitle: 'Photo, name, bio',
              isFirst: true,
              onTap: () => context.push('/edit-profile'),
            ),
            _buildDivider(),
            _buildNavTile(
              icon: Icons.quiz_rounded,
              title: 'Taste Match Quiz',
              subtitle: 'Retake your creative quiz',
              iconColor: AppColors.accent,
              onTap: () => context.push('/taste-match-quiz'),
            ),
            _buildDivider(),
            _buildNavTile(
              icon: Icons.link_rounded,
              title: 'Linked Accounts',
              subtitle: 'Instagram, YouTube, Behance',
              iconColor: AppColors.coolTeal,
              isLast: true,
            ),
          ],
        ),
      ],
    ).animate().fadeIn(duration: 200.ms);
  }

  Widget _buildPreferencesSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionHeader('Preferences', Icons.tune_rounded),
        _buildSettingsCard(
          children: [
            _buildNavTile(
              icon: Icons.palette_outlined,
              title: 'Appearance',
              subtitle: 'Theme, colors',
              isFirst: true,
            ),
            _buildDivider(),
            _buildNavTile(
              icon: Icons.translate_rounded,
              title: 'Language',
              subtitle: 'English',
              iconColor: AppColors.info,
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'English',
                    style: TextStyle(
                      color: AppColors.textSecondaryLight.withOpacity(0.5),
                      fontSize: 13,
                    ),
                  ),
                  const SizedBox(width: 4),
                  Icon(
                    Icons.chevron_right_rounded,
                    color: AppColors.textSecondaryLight.withOpacity(0.3),
                    size: 22,
                  ),
                ],
              ),
            ),
            _buildDivider(),
            _buildNavTile(
              icon: Icons.high_quality_rounded,
              title: 'Content Quality',
              subtitle: 'Streaming & download quality',
              iconColor: AppColors.warning,
              isLast: true,
            ),
          ],
        ),
      ],
    ).animate().fadeIn(delay: 20.ms, duration: 200.ms);
  }

  Widget _buildNotificationsSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionHeader('Notifications', Icons.notifications_none_rounded),
        _buildSettingsCard(
          children: [
            _buildSwitchTile(
              icon: Icons.notifications_active_rounded,
              title: 'Push Notifications',
              subtitle: 'Alerts & updates',
              value: _pushNotifications,
              onChanged: (v) => setState(() => _pushNotifications = v),
              isFirst: true,
            ),
            _buildDivider(),
            _buildSwitchTile(
              icon: Icons.chat_bubble_outline_rounded,
              title: 'Messages',
              subtitle: 'New message alerts',
              value: _messageNotifications,
              onChanged: (v) => setState(() => _messageNotifications = v),
              iconColor: AppColors.coolTeal,
            ),
            _buildDivider(),
            _buildSwitchTile(
              icon: Icons.work_outline_rounded,
              title: 'Collaboration Requests',
              subtitle: 'Collab invitations',
              value: _collabNotifications,
              onChanged: (v) => setState(() => _collabNotifications = v),
              iconColor: AppColors.accent,
            ),
            _buildDivider(),
            _buildSwitchTile(
              icon: Icons.email_outlined,
              title: 'Email Digest',
              subtitle: 'Weekly summary',
              value: _emailDigest,
              onChanged: (v) => setState(() => _emailDigest = v),
              iconColor: AppColors.warning,
              isLast: true,
            ),
          ],
        ),
      ],
    ).animate().fadeIn(delay: 40.ms, duration: 200.ms);
  }

  Widget _buildPrivacySection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionHeader('Privacy & Security', Icons.shield_outlined),
        _buildSettingsCard(
          children: [
            _buildSwitchTile(
              icon: Icons.visibility_outlined,
              title: 'Public Profile',
              subtitle: 'Anyone can view your profile',
              value: _profilePublic,
              onChanged: (v) => setState(() => _profilePublic = v),
              isFirst: true,
            ),
            _buildDivider(),
            _buildSwitchTile(
              icon: Icons.circle,
              title: 'Online Status',
              subtitle: 'Show when you\'re active',
              value: _showOnlineStatus,
              onChanged: (v) => setState(() => _showOnlineStatus = v),
              iconColor: AppColors.success,
            ),
            _buildDivider(),
            _buildNavTile(
              icon: Icons.block_rounded,
              title: 'Blocked Users',
              iconColor: AppColors.error,
            ),
            _buildDivider(),
            _buildNavTile(
              icon: Icons.security_rounded,
              title: 'Two-Factor Authentication',
              subtitle: 'Extra layer of security',
              iconColor: AppColors.accent,
              isLast: true,
            ),
          ],
        ),
      ],
    ).animate().fadeIn(delay: 60.ms, duration: 200.ms);
  }

  Widget _buildSupportSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionHeader('Support', Icons.help_outline_rounded),
        _buildSettingsCard(
          children: [
            _buildNavTile(
              icon: Icons.support_agent_rounded,
              title: 'Help Center',
              subtitle: 'FAQs & support',
              isFirst: true,
            ),
            _buildDivider(),
            _buildNavTile(
              icon: Icons.movie_creation_outlined,
              title: 'About Movie Mafia',
              iconColor: AppColors.accent,
            ),
            _buildDivider(),
            _buildNavTile(
              icon: Icons.description_outlined,
              title: 'Terms & Privacy Policy',
              iconColor: AppColors.textSecondaryLight,
            ),
            _buildDivider(),
            _buildNavTile(
              icon: Icons.star_outline_rounded,
              title: 'Rate the App',
              subtitle: 'Love Movie Mafia? Leave a review!',
              iconColor: AppColors.warning,
              isLast: true,
            ),
          ],
        ),
      ],
    ).animate().fadeIn(delay: 80.ms, duration: 200.ms);
  }

  // ─── BOTTOM ACTIONS ───────────────────────────

  Widget _buildLogoutButton() {
    return GestureDetector(
      onTap: _showLogoutDialog,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: AppColors.error.withOpacity(0.3),
            width: 1.5,
          ),
          color: AppColors.error.withOpacity(0.04),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.logout_rounded,
              color: AppColors.error.withOpacity(0.8),
              size: 20,
            ),
            const SizedBox(width: 10),
            Text(
              'Sign Out',
              style: TextStyle(
                color: AppColors.error.withOpacity(0.8),
                fontWeight: FontWeight.w700,
                fontSize: 15,
              ),
            ),
          ],
        ),
      ),
    ).animate().fadeIn(delay: 100.ms, duration: 250.ms);
  }

  Widget _buildDeleteAccount() {
    return TextButton(
      onPressed: () {},
      child: Text(
        'Delete Account',
        style: TextStyle(
          color: AppColors.textSecondaryLight.withOpacity(0.4),
          fontSize: 13,
          fontWeight: FontWeight.w500,
        ),
      ),
    ).animate().fadeIn(delay: 125.ms, duration: 250.ms);
  }

  Widget _buildAppVersion() {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
          decoration: BoxDecoration(
            color: AppColors.primary.withOpacity(0.05),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.movie_creation_rounded,
                color: AppColors.primary.withOpacity(0.4),
                size: 14,
              ),
              const SizedBox(width: 6),
              Text(
                'Movie Mafia v1.0.0',
                style: TextStyle(
                  color: AppColors.textSecondaryLight.withOpacity(0.4),
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 6),
        Text(
          'Made with ♥ for creatives',
          style: TextStyle(
            color: AppColors.textSecondaryLight.withOpacity(0.3),
            fontSize: 11,
          ),
        ),
      ],
    ).animate().fadeIn(delay: 150.ms, duration: 250.ms);
  }
}
