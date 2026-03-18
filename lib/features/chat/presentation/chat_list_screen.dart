import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_colors.dart';

// ─── Data Model ────────────────────────────────────────────────

class _ChatContact {
  final String id;
  final String name;
  final String role;
  final String avatarUrl;
  final String lastMessage;
  final String time;
  final int unread;
  final bool isOnline;
  final bool hasActiveStory;
  final bool isTyping;

  const _ChatContact({
    required this.id,
    required this.name,
    required this.role,
    required this.avatarUrl,
    required this.lastMessage,
    required this.time,
    this.unread = 0,
    this.isOnline = false,
    this.hasActiveStory = false,
    this.isTyping = false,
  });
}

final _contacts = [
  const _ChatContact(
    id: 'c1',
    name: 'Sofia Chen',
    role: 'Director of Photography',
    avatarUrl: 'https://i.pravatar.cc/300?img=47',
    lastMessage: 'The colour grade looks incredible! ✨',
    time: 'Now',
    unread: 3,
    isOnline: true,
    hasActiveStory: true,
    isTyping: true,
  ),
  const _ChatContact(
    id: 'c2',
    name: 'Marcus Webb',
    role: 'VFX Supervisor',
    avatarUrl: 'https://i.pravatar.cc/300?img=11',
    lastMessage: 'Sent you the final composite files.',
    time: '2m',
    unread: 1,
    isOnline: true,
    hasActiveStory: true,
  ),
  const _ChatContact(
    id: 'c3',
    name: 'Priya Sharma',
    role: 'Sound Designer',
    avatarUrl: 'https://i.pravatar.cc/300?img=55',
    lastMessage: 'Can we sync the ambience to the 48fps cut?',
    time: '11m',
    isOnline: false,
    hasActiveStory: false,
  ),
  const _ChatContact(
    id: 'c4',
    name: 'Ethan Novak',
    role: 'Cinematographer',
    avatarUrl: 'https://i.pravatar.cc/300?img=15',
    lastMessage: '🎬 Shared a storyboard',
    time: '1h',
    unread: 0,
    isOnline: true,
    hasActiveStory: true,
  ),
  const _ChatContact(
    id: 'c5',
    name: 'Aiko Tanaka',
    role: 'Production Designer',
    avatarUrl: 'https://i.pravatar.cc/300?img=56',
    lastMessage: 'The set dressing for scene 14 is ready.',
    time: '3h',
    isOnline: false,
  ),
  const _ChatContact(
    id: 'c6',
    name: 'Leo Harmon',
    role: 'Editor',
    avatarUrl: 'https://i.pravatar.cc/300?img=3',
    lastMessage: 'Rough cut is uploaded to the drive.',
    time: 'Yesterday',
    isOnline: false,
  ),
  const _ChatContact(
    id: 'c7',
    name: 'Zara King',
    role: 'Costume Designer',
    avatarUrl: 'https://i.pravatar.cc/300?img=44',
    lastMessage: 'Which era are we going for the lead?',
    time: 'Yesterday',
    isOnline: false,
  ),
  const _ChatContact(
    id: 'c8',
    name: 'Dion Pascal',
    role: 'Colorist',
    avatarUrl: 'https://i.pravatar.cc/300?img=8',
    lastMessage: 'LUT pack delivered. Check your inbox.',
    time: 'Mon',
    isOnline: false,
  ),
];

// ─── Screen ────────────────────────────────────────────────────

class ChatListScreen extends StatefulWidget {
  const ChatListScreen({super.key});

  @override
  State<ChatListScreen> createState() => _ChatListScreenState();
}

class _ChatListScreenState extends State<ChatListScreen> {
  final _searchController = TextEditingController();
  final _searchFocus = FocusNode();
  String _query = '';
  String _filter = 'All'; // All · Unread · Online

  @override
  void dispose() {
    _searchController.dispose();
    _searchFocus.dispose();
    super.dispose();
  }

  List<_ChatContact> get _filtered {
    var list = _contacts.where((c) {
      if (_filter == 'Unread') return c.unread > 0;
      if (_filter == 'Online') return c.isOnline;
      return true;
    }).toList();
    if (_query.isNotEmpty) {
      list = list
          .where(
            (c) =>
                c.name.toLowerCase().contains(_query.toLowerCase()) ||
                c.role.toLowerCase().contains(_query.toLowerCase()),
          )
          .toList();
    }
    return list;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      body: Stack(
        children: [
          // Background accent
          RepaintBoundary(
            child: Positioned(
              top: -80,
              right: -60,
              child: Container(
                width: 280,
                height: 280,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(
                    colors: [
                      AppColors.primary.withValues(alpha: 0.06),
                      AppColors.primary.withValues(alpha: 0),
                    ],
                  ),
                ),
              ),
            ),
          ),
          SafeArea(
            child: Column(
              children: [
                _buildHeader(),
                _buildSearchBar(),
                _buildFilterChips(),
                _buildActiveStories(),
                const SizedBox(height: 8),
                _buildSectionLabel(),
                Expanded(child: _buildChatList()),
              ],
            ),
          ),
        ],
      ),
      floatingActionButton: _buildComposeFab(),
    );
  }

  // ─── HEADER ───────────────────────────────────────

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 20, 20, 8),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Messages',
                  style: const TextStyle(
                    color: AppColors.textPrimaryLight,
                    fontSize: 30,
                    fontWeight: FontWeight.w900,
                    letterSpacing: -0.8,
                  ),
                ),
                Text(
                  '${_contacts.where((c) => c.unread > 0).length} unread conversations',
                  style: TextStyle(
                    color: AppColors.textSecondaryLight.withValues(alpha: 0.6),
                    fontSize: 13,
                  ),
                ),
              ],
            ),
          ),
          // Notification bell
          _HeaderAction(icon: Icons.notifications_none_rounded, badge: true),
        ],
      ),
    ).animate().fadeIn(duration: 200.ms);
  }

  // ─── SEARCH ───────────────────────────────────────

  Widget _buildSearchBar() {
    return Padding(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
          child: Focus(
            onFocusChange: (focused) => setState(() {}),
            child: Builder(
              builder: (context) {
                final isFocused = Focus.of(context).hasFocus;
                return AnimatedScale(
                  scale: isFocused ? 1.02 : 1.0,
                  duration: 200.ms,
                  curve: Curves.easeOutCubic,
                  child: AnimatedContainer(
                    duration: 200.ms,
                    height: 56,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: isFocused
                            ? AppColors.primary.withValues(alpha: 0.5)
                            : AppColors.border.withValues(alpha: 0.5),
                        width: 1.5,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: isFocused
                              ? AppColors.primary.withValues(alpha: 0.15)
                              : Colors.black.withValues(alpha: 0.05),
                          blurRadius: isFocused ? 20 : 15,
                          offset: const Offset(0, 8),
                        ),
                        if (isFocused)
                          BoxShadow(
                            color: AppColors.primary.withValues(alpha: 0.05),
                            blurRadius: 2,
                            spreadRadius: 2,
                          ),
                      ],
                    ),
                    child: Row(
                      children: [
                        const SizedBox(width: 16),
                        Icon(
                          Icons.search_rounded,
                          color: isFocused
                              ? AppColors.primary
                              : AppColors.textSecondaryLight.withValues(
                                  alpha: 0.4,
                                ),
                          size: 22,
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: TextField(
                            controller: _searchController,
                            focusNode: _searchFocus,
                            onChanged: (v) => setState(() => _query = v),
                            onTap: () => setState(() {}),
                            onSubmitted: (_) {
                              _searchFocus.unfocus();
                            },
                            style: const TextStyle(
                              color: AppColors.textPrimaryLight,
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                            ),
                            decoration: InputDecoration(
                              hintText: 'Search collaborators...',
                              hintStyle: TextStyle(
                                color: AppColors.textSecondaryLight.withValues(
                                  alpha: 0.4,
                                ),
                                fontSize: 15,
                              ),
                              border: InputBorder.none,
                              isCollapsed: true,
                            ),
                          ),
                        ),
                        if (_query.isNotEmpty)
                          _SearchBarAction(
                            icon: Icons.close_rounded,
                            onTap: () {
                              _searchController.clear();
                              _searchFocus.unfocus();
                              setState(() {
                                _query = '';
                              });
                            },
                          )
                        else ...[
                          _SearchBarAction(
                            icon: Icons.mic_rounded,
                            onTap: () {},
                          ),
                          const SizedBox(width: 4),
                          _SearchBarAction(
                            icon: Icons.tune_rounded,
                            color: _filter != 'All' ? AppColors.primary : null,
                            onTap: () {
                              // Toggle logic or show menu
                            },
                          ),
                        ],
                        const SizedBox(width: 8),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        )
        .animate()
        .fadeIn(delay: 40.ms, duration: 250.ms)
        .slideY(begin: 0.1, end: 0);
  }

  // ─── FILTER CHIPS ─────────────────────────────────

  Widget _buildFilterChips() {
    const filters = ['All', 'Unread', 'Online'];
    return SizedBox(
      height: 46,
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 20),
        children: filters.map((f) {
          final selected = _filter == f;
          return GestureDetector(
            onTap: () => setState(() => _filter = f),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              margin: const EdgeInsets.only(right: 8, top: 8, bottom: 4),
              padding: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                gradient: selected ? AppColors.primaryGradient : null,
                color: selected ? null : Colors.white,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: selected
                      ? Colors.transparent
                      : AppColors.border.withValues(alpha: 0.6),
                ),
                boxShadow: selected
                    ? [
                        BoxShadow(
                          color: AppColors.primary.withValues(alpha: 0.22),
                          blurRadius: 8,
                          offset: const Offset(0, 3),
                        ),
                      ]
                    : null,
              ),
              child: Center(
                child: Text(
                  f,
                  style: TextStyle(
                    color: selected
                        ? Colors.white
                        : AppColors.textSecondaryLight.withValues(alpha: 0.6),
                    fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                    fontSize: 13,
                  ),
                ),
              ),
            ),
          );
        }).toList(),
      ),
    ).animate().fadeIn(delay: 50.ms, duration: 200.ms);
  }

  // ─── ACTIVE STORIES ───────────────────────────────

  Widget _buildActiveStories() {
    final storyContacts = _contacts.where((c) => c.hasActiveStory).toList();
    if (_query.isNotEmpty) return const SizedBox.shrink();
    return SizedBox(
      height: 92,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 20),
        itemCount: storyContacts.length + 1, // +1 for "My Story"
        separatorBuilder: (_, __) => const SizedBox(width: 16),
        itemBuilder: (context, index) {
          if (index == 0) return _MyStoryBubble();
          final c = storyContacts[index - 1];
          return _StoryBubble(contact: c);
        },
      ),
    ).animate().fadeIn(delay: 60.ms, duration: 200.ms);
  }

  // ─── SECTION LABEL ────────────────────────────────

  Widget _buildSectionLabel() {
    final count = _filtered.length;
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 4, 24, 4),
      child: Row(
        children: [
          Text(
            _query.isNotEmpty
                ? 'Results'
                : _filter == 'All'
                ? 'Recent'
                : _filter,
            style: TextStyle(
              color: AppColors.textSecondaryLight.withValues(alpha: 0.45),
              fontSize: 11,
              fontWeight: FontWeight.w800,
              letterSpacing: 1.8,
            ),
          ),
          const SizedBox(width: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
            decoration: BoxDecoration(
              color: AppColors.primary.withValues(alpha: 0.08),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              '$count',
              style: TextStyle(
                color: AppColors.primary.withValues(alpha: 0.7),
                fontSize: 10,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ─── CHAT LIST ────────────────────────────────────

  Widget _buildChatList() {
    final list = _filtered;
    if (list.isEmpty) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.search_off_rounded,
              color: AppColors.textSecondaryLight.withValues(alpha: 0.3),
              size: 60,
            ),
            const SizedBox(height: 12),
            Text(
              'No conversations found',
              style: TextStyle(
                color: AppColors.textSecondaryLight.withValues(alpha: 0.5),
                fontSize: 15,
              ),
            ),
          ],
        ),
      );
    }
    return ListView.builder(
      padding: const EdgeInsets.only(top: 8, bottom: 100),
      physics: const BouncingScrollPhysics(),
      itemCount: list.length,
      itemBuilder: (context, i) {
        return _ChatTile(
          contact: list[i],
          onTap: () => context.push('/chat/${list[i].id}'),
        ).animate().fadeIn(delay: (60 + i * 25).ms, duration: 180.ms);
      },
    );
  }

  // ─── FAB ──────────────────────────────────────────

  Widget _buildComposeFab() {
    return Container(
      decoration: BoxDecoration(
        gradient: AppColors.primaryGradient,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withValues(alpha: 0.35),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(18),
          onTap: () {},
          child: const Padding(
            padding: EdgeInsets.symmetric(horizontal: 22, vertical: 16),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.edit_rounded, color: Colors.white, size: 20),
                SizedBox(width: 8),
                Text(
                  'New Message',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w700,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ─── STORY BUBBLES ─────────────────────────────────────────────

class _MyStoryBubble extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Stack(
          alignment: Alignment.bottomRight,
          children: [
            Container(
              width: 60,
              height: 60,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: AppColors.border, width: 2),
              ),
              child: ClipOval(
                child: Image.network(
                  'https://i.pravatar.cc/300?img=12',
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => Container(
                    color: AppColors.surfaceLight,
                    child: const Icon(
                      Icons.person,
                      color: AppColors.textSecondaryLight,
                    ),
                  ),
                ),
              ),
            ),
            Container(
              width: 22,
              height: 22,
              decoration: BoxDecoration(
                gradient: AppColors.primaryGradient,
                shape: BoxShape.circle,
                border: Border.all(color: Colors.white, width: 2),
              ),
              child: const Icon(Icons.add, color: Colors.white, size: 13),
            ),
          ],
        ),
        const SizedBox(height: 6),
        const Text(
          'My Story',
          style: TextStyle(
            color: AppColors.textSecondaryLight,
            fontSize: 11,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}

class _StoryBubble extends StatelessWidget {
  final _ChatContact contact;
  const _StoryBubble({required this.contact});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 64,
          height: 64,
          padding: const EdgeInsets.all(2.5),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: AppColors.primaryGradient,
          ),
          child: Container(
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: Colors.white, width: 2),
            ),
            child: ClipOval(
              child: Image.network(
                contact.avatarUrl,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => Container(
                  color: AppColors.primary.withValues(alpha: 0.1),
                  child: const Icon(Icons.person, color: AppColors.primary),
                ),
              ),
            ),
          ),
        ),
        const SizedBox(height: 6),
        SizedBox(
          width: 64,
          child: Text(
            contact.name.split(' ').first,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: AppColors.textPrimaryLight,
              fontSize: 11,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
  }
}

// ─── HEADER ACTION ─────────────────────────────────────────────

class _HeaderAction extends StatelessWidget {
  final IconData icon;
  final bool badge;
  const _HeaderAction({required this.icon, this.badge = false});

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          width: 44,
          height: 44,
          decoration: BoxDecoration(
            color: AppColors.surfaceLight,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: AppColors.border.withValues(alpha: 0.6)),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.03),
                blurRadius: 10,
              ),
            ],
          ),
          child: Icon(icon, color: AppColors.textPrimaryLight, size: 20),
        ),
        if (badge)
          Positioned(
            top: -2,
            right: -2,
            child: Container(
              width: 10,
              height: 10,
              decoration: BoxDecoration(
                gradient: AppColors.primaryGradient,
                shape: BoxShape.circle,
                border: Border.all(color: Colors.white, width: 1.5),
              ),
            ),
          ),
      ],
    );
  }
}

// ─── CHAT TILE ─────────────────────────────────────────────────

class _ChatTile extends StatelessWidget {
  final _ChatContact contact;
  final VoidCallback onTap;
  const _ChatTile({required this.contact, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final hasUnread = contact.unread > 0;
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: hasUnread
              ? AppColors.primary.withValues(alpha: 0.04)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(20),
          border: hasUnread
              ? Border.all(color: AppColors.primary.withValues(alpha: 0.08))
              : null,
        ),
        child: Row(
          children: [
            // Avatar with online indicator
            Stack(
              clipBehavior: Clip.none,
              children: [
                Container(
                  width: 56,
                  height: 56,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.primary.withValues(alpha: 0.1),
                        blurRadius: 12,
                        spreadRadius: 1,
                      ),
                    ],
                  ),
                  child: ClipOval(
                    child: Image.network(
                      contact.avatarUrl,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => Container(
                        color: AppColors.primary.withValues(alpha: 0.1),
                        child: const Icon(
                          Icons.person,
                          color: AppColors.primary,
                          size: 28,
                        ),
                      ),
                    ),
                  ),
                ),
                if (contact.isOnline)
                  Positioned(
                    right: 1,
                    bottom: 1,
                    child: Container(
                      width: 14,
                      height: 14,
                      decoration: BoxDecoration(
                        color: AppColors.success,
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.white, width: 2.5),
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(width: 14),
            // Text content
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          contact.name,
                          style: TextStyle(
                            color: AppColors.textPrimaryLight,
                            fontSize: 15.5,
                            fontWeight: hasUnread
                                ? FontWeight.w800
                                : FontWeight.w600,
                            letterSpacing: -0.2,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      Text(
                        contact.time,
                        style: TextStyle(
                          color: hasUnread
                              ? AppColors.primary
                              : AppColors.textSecondaryLight.withValues(
                                  alpha: 0.5,
                                ),
                          fontSize: 11,
                          fontWeight: hasUnread
                              ? FontWeight.w700
                              : FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 3),
                  Row(
                    children: [
                      Expanded(
                        child: contact.isTyping
                            ? _TypingIndicator()
                            : Text(
                                contact.lastMessage,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  color: hasUnread
                                      ? AppColors.textPrimaryLight.withValues(
                                          alpha: 0.7,
                                        )
                                      : AppColors.textSecondaryLight.withValues(
                                          alpha: 0.55,
                                        ),
                                  fontSize: 13,
                                  fontWeight: hasUnread
                                      ? FontWeight.w600
                                      : FontWeight.w400,
                                ),
                              ),
                      ),
                      if (hasUnread) ...[
                        const SizedBox(width: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 7,
                            vertical: 3,
                          ),
                          decoration: BoxDecoration(
                            gradient: AppColors.primaryGradient,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            contact.unread.toString(),
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 11,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                  const SizedBox(height: 2),
                  Text(
                    contact.role,
                    style: TextStyle(
                      color: AppColors.textSecondaryLight.withValues(
                        alpha: 0.4,
                      ),
                      fontSize: 11,
                      fontWeight: FontWeight.w500,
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
}

// ─── TYPING INDICATOR ──────────────────────────────────────────

class _TypingIndicator extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          'typing',
          style: TextStyle(
            color: AppColors.primary.withValues(alpha: 0.7),
            fontSize: 13,
            fontStyle: FontStyle.italic,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(width: 4),
        ...List.generate(3, (i) {
          return Container(
            margin: const EdgeInsets.only(right: 2),
            child:
                Container(
                      width: 4,
                      height: 4,
                      decoration: BoxDecoration(
                        color: AppColors.primary.withValues(alpha: 0.6),
                        shape: BoxShape.circle,
                      ),
                    )
                    .animate(onPlay: (c) => c.repeat())
                    .fadeIn(delay: (i * 200).ms, duration: 400.ms)
                    .then()
                    .fadeOut(duration: 400.ms),
          );
        }),
      ],
    );
  }
}

// ─── SEARCH BAR ACTION ─────────────────────────────────────────

class _SearchBarAction extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;
  final Color? color;
  const _SearchBarAction({required this.icon, required this.onTap, this.color});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        width: 36,
        height: 36,
        decoration: BoxDecoration(
          color:
              color?.withValues(alpha: 0.1) ??
              AppColors.textSecondaryLight.withValues(alpha: 0.05),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Icon(
          icon,
          size: 18,
          color: color ?? AppColors.textSecondaryLight.withValues(alpha: 0.5),
        ),
      ),
    );
  }
}
