import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_colors.dart';

// ─── Data ──────────────────────────────────────────────────────

class _Message {
  final int id;
  final bool isMe;
  final String text;
  final String time;
  final MessageType type;
  final String? reaction;

  const _Message({
    required this.id,
    required this.isMe,
    required this.text,
    required this.time,
    this.type = MessageType.text,
    this.reaction,
  });
}

enum MessageType { text, image, collab }

final _demoMessages = <_Message>[
  const _Message(
    id: 1,
    isMe: false,
    text:
        "Hey! Just finished reviewing the colour grade for scene 14 — it's stunning 🎬",
    time: '10:12 AM',
  ),
  const _Message(
    id: 2,
    isMe: true,
    text: 'Thank you! Marcus really nailed the teal-orange separation.',
    time: '10:14 AM',
    reaction: '🔥',
  ),
  const _Message(
    id: 3,
    isMe: false,
    text:
        'The RED V-Raptor footage holds so well in post. What LUT pack did you start with?',
    time: '10:15 AM',
  ),
  const _Message(
    id: 4,
    isMe: true,
    text:
        "We used Dion's custom Noir-Teal pack, then pushed the shadows about +15.",
    time: '10:17 AM',
  ),
  const _Message(
    id: 5,
    isMe: false,
    text: '🎬 Collaboration Proposal Sent',
    time: '10:19 AM',
    type: MessageType.collab,
  ),
  const _Message(
    id: 6,
    isMe: true,
    text: "Absolutely, let's lock the final cut by Friday!",
    time: '10:21 AM',
    reaction: '✅',
  ),
  const _Message(
    id: 7,
    isMe: false,
    text: "Perfect. I'll ping the sound team to sync the final 5.1 mix.",
    time: '10:22 AM',
  ),
  const _Message(
    id: 8,
    isMe: true,
    text: 'Amazing. This project is going to be our best yet 🚀',
    time: '10:24 AM',
  ),
];

// ─── Screen ────────────────────────────────────────────────────

class IndividualChatScreen extends StatefulWidget {
  final String chatId;
  const IndividualChatScreen({super.key, required this.chatId});

  @override
  State<IndividualChatScreen> createState() => _IndividualChatScreenState();
}

class _IndividualChatScreenState extends State<IndividualChatScreen> {
  final _msgController = TextEditingController();
  final _scrollController = ScrollController();
  final _focusNode = FocusNode();
  bool _hasText = false;
  bool _isMenuExpanded = false;

  @override
  void initState() {
    super.initState();
    _msgController.addListener(() {
      final hasText = _msgController.text.trim().isNotEmpty;
      if (hasText != _hasText) setState(() => _hasText = hasText);
    });
  }

  @override
  void dispose() {
    _msgController.dispose();
    _scrollController.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F7FF),
      body: Column(
        children: [
          _buildAppBar(context),
          Expanded(child: _buildMessageList()),
          _buildInputBar(context),
        ],
      ),
    );
  }

  // ─── APP BAR ──────────────────────────────────────

  Widget _buildAppBar(BuildContext context) {
    return Container(
      color: Colors.white,
      padding: EdgeInsets.only(top: MediaQuery.of(context).padding.top),
      child: Container(
        height: 68,
        padding: const EdgeInsets.symmetric(horizontal: 8),
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.04),
              blurRadius: 12,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Row(
          children: [
            // Back button
            IconButton(
              icon: const Icon(
                Icons.arrow_back_ios_new_rounded,
                color: AppColors.textPrimaryLight,
                size: 20,
              ),
              onPressed: () => context.pop(),
            ),
            // Avatar
            Stack(
              clipBehavior: Clip.none,
              children: [
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: AppColors.primary.withValues(alpha: 0.15),
                      width: 2,
                    ),
                  ),
                  child: ClipOval(
                    child: Image.network(
                      'https://i.pravatar.cc/300?img=47',
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => Container(
                        color: AppColors.primary.withValues(alpha: 0.1),
                        child: const Icon(
                          Icons.person,
                          color: AppColors.primary,
                          size: 22,
                        ),
                      ),
                    ),
                  ),
                ),
                Positioned(
                  right: 0,
                  bottom: 0,
                  child: Container(
                    width: 13,
                    height: 13,
                    decoration: BoxDecoration(
                      color: AppColors.success,
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.white, width: 2),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(width: 12),
            // Name & status
            Expanded(
              child: GestureDetector(
                onTap: () {},
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text(
                      'Sofia Chen',
                      style: TextStyle(
                        color: AppColors.textPrimaryLight,
                        fontSize: 16,
                        fontWeight: FontWeight.w800,
                        letterSpacing: -0.3,
                      ),
                    ),
                    Row(
                      children: [
                        Container(
                          width: 6,
                          height: 6,
                          decoration: const BoxDecoration(
                            color: AppColors.success,
                            shape: BoxShape.circle,
                          ),
                        ),
                        const SizedBox(width: 5),
                        Text(
                          'Online · DOP',
                          style: TextStyle(
                            color: AppColors.textSecondaryLight.withValues(
                              alpha: 0.6,
                            ),
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            // Actions
            _AppBarAction(icon: Icons.videocam_outlined, onTap: () {}),
            const SizedBox(width: 4),
            _AppBarAction(icon: Icons.call_outlined, onTap: () {}),
            const SizedBox(width: 4),
            _AppBarAction(icon: Icons.more_vert_rounded, onTap: () {}),
            const SizedBox(width: 4),
          ],
        ),
      ),
    );
  }

  // ─── MESSAGE LIST ─────────────────────────────────

  Widget _buildMessageList() {
    return ListView.builder(
      controller: _scrollController,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
      reverse: true,
      physics: const BouncingScrollPhysics(),
      itemCount: _demoMessages.length + 1, // +1 for date header
      itemBuilder: (context, i) {
        if (i == _demoMessages.length) {
          return _DateSeparator(label: 'Today');
        }
        final msg = _demoMessages[_demoMessages.length - 1 - i];
        final nextMsg = (i < _demoMessages.length - 1)
            ? _demoMessages[_demoMessages.length - 2 - i]
            : null;
        final isLastInGroup = nextMsg == null || nextMsg.isMe != msg.isMe;
        return _MessageBubble(
          message: msg,
          showAvatar: !msg.isMe && isLastInGroup,
        ).animate().fadeIn(delay: (i * 15).clamp(0, 200).ms, duration: 160.ms);
      },
    );
  }

  // ─── INPUT BAR ────────────────────────────────────

  Widget _buildInputBar(BuildContext context) {
    return Container(
      margin: EdgeInsets.fromLTRB(
        16,
        0,
        16,
        MediaQuery.of(context).padding.bottom + 16,
      ),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.8),
        borderRadius: BorderRadius.circular(32),
        border: Border.all(
          color: Colors.white.withValues(alpha: 0.5),
          width: 1.5,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(
              alpha: _focusNode.hasFocus ? 0.08 : 0.04,
            ),
            blurRadius: _focusNode.hasFocus ? 24 : 16,
            offset: const Offset(0, 4),
          ),
          if (_focusNode.hasFocus)
            BoxShadow(
              color: AppColors.primary.withValues(alpha: 0.04),
              blurRadius: 4,
              spreadRadius: 2,
            ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(32),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
          child: Padding(
            padding: const EdgeInsets.all(6),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                // Expandable Menu
                AnimatedContainer(
                  duration: 350.ms,
                  curve: Curves.easeOutBack,
                  width: _isMenuExpanded ? 180 : 50,
                  height: 50,
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    physics: const NeverScrollableScrollPhysics(),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        _buildMenuToggle(),
                        if (_isMenuExpanded) ...[
                          const SizedBox(width: 8),
                          _buildQuickAction(Icons.image_rounded, Colors.orange),
                          _buildQuickAction(
                            Icons.camera_alt_rounded,
                            Colors.blue,
                          ),
                          _buildQuickAction(Icons.mic_none_rounded, Colors.red),
                        ],
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                // Text field
                Expanded(
                  child: Container(
                    constraints: const BoxConstraints(minHeight: 50),
                    alignment: Alignment.centerLeft,
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: TextField(
                      controller: _msgController,
                      focusNode: _focusNode,
                      onTap: () {
                        if (_isMenuExpanded) {
                          setState(() => _isMenuExpanded = false);
                        }
                        setState(() {});
                      },
                      maxLines: 5,
                      minLines: 1,
                      keyboardType: TextInputType.multiline,
                      textCapitalization: TextCapitalization.sentences,
                      style: const TextStyle(
                        color: AppColors.textPrimaryLight,
                        fontSize: 16,
                        height: 1.4,
                      ),
                      decoration: InputDecoration(
                        hintText: 'Message Sofia...',
                        hintStyle: TextStyle(
                          color: AppColors.textSecondaryLight.withValues(
                            alpha: 0.45,
                          ),
                          fontSize: 15,
                        ),
                        border: InputBorder.none,
                        isDense: true,
                        contentPadding: const EdgeInsets.symmetric(
                          vertical: 14,
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                // Send / Emoji
                _buildTrailingAction(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildMenuToggle() {
    return GestureDetector(
      onTap: () => setState(() => _isMenuExpanded = !_isMenuExpanded),
      child: AnimatedContainer(
        duration: 300.ms,
        width: 50,
        height: 50,
        decoration: BoxDecoration(
          gradient: AppColors.primaryGradient,
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: AppColors.primary.withValues(alpha: 0.3),
              blurRadius: 8,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: AnimatedRotation(
          duration: 350.ms,
          turns: _isMenuExpanded ? 0.125 : 0, // 45 degrees
          child: const Icon(Icons.add_rounded, color: Colors.white, size: 28),
        ),
      ),
    );
  }

  Widget _buildQuickAction(IconData icon, Color color) {
    return Container(
      width: 44,
      height: 44,
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        shape: BoxShape.circle,
      ),
      child: Icon(icon, color: color, size: 20),
    ).animate().scale(duration: 300.ms, curve: Curves.easeOutBack).fadeIn();
  }

  Widget _buildTrailingAction() {
    return AnimatedSwitcher(
      duration: 250.ms,
      transitionBuilder: (child, anim) =>
          ScaleTransition(scale: anim, child: child),
      child: _hasText
          ? _SendButton(
              onTap: () {
                if (_msgController.text.trim().isNotEmpty) {
                  _msgController.clear();
                  setState(() => _hasText = false);
                }
              },
            )
          : GestureDetector(
              onTap: () {},
              child: Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  color: AppColors.textSecondaryLight.withValues(alpha: 0.05),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.emoji_emotions_outlined,
                  color: AppColors.textSecondaryLight.withValues(alpha: 0.4),
                  size: 24,
                ),
              ),
            ),
    );
  }
}

// ─── MESSAGE BUBBLE ────────────────────────────────────────────

class _MessageBubble extends StatelessWidget {
  final _Message message;
  final bool showAvatar;
  const _MessageBubble({required this.message, required this.showAvatar});

  @override
  Widget build(BuildContext context) {
    final isMe = message.isMe;

    if (message.type == MessageType.collab) {
      return _CollabCard(message: message);
    }

    return Container(
      margin: EdgeInsets.only(
        bottom: 6,
        left: isMe ? 60 : 0,
        right: isMe ? 0 : 60,
      ),
      child: Row(
        mainAxisAlignment: isMe
            ? MainAxisAlignment.end
            : MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          // Sender avatar
          if (!isMe)
            Padding(
              padding: const EdgeInsets.only(right: 8),
              child: showAvatar
                  ? ClipOval(
                      child: Image.network(
                        'https://i.pravatar.cc/300?img=47',
                        width: 30,
                        height: 30,
                        fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) => Container(
                          width: 30,
                          height: 30,
                          decoration: BoxDecoration(
                            color: AppColors.primary.withValues(alpha: 0.1),
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            Icons.person,
                            color: AppColors.primary,
                            size: 16,
                          ),
                        ),
                      ),
                    )
                  : const SizedBox(width: 30),
            ),
          // Bubble
          Column(
            crossAxisAlignment: isMe
                ? CrossAxisAlignment.end
                : CrossAxisAlignment.start,
            children: [
              Stack(
                clipBehavior: Clip.none,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 11,
                    ),
                    constraints: BoxConstraints(
                      maxWidth: MediaQuery.of(context).size.width * 0.65,
                    ),
                    decoration: BoxDecoration(
                      gradient: isMe ? AppColors.primaryGradient : null,
                      color: isMe ? null : Colors.white,
                      borderRadius: BorderRadius.only(
                        topLeft: const Radius.circular(20),
                        topRight: const Radius.circular(20),
                        bottomLeft: Radius.circular(isMe ? 20 : 4),
                        bottomRight: Radius.circular(isMe ? 4 : 20),
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: isMe
                              ? AppColors.primary.withValues(alpha: 0.2)
                              : Colors.black.withValues(alpha: 0.05),
                          blurRadius: 12,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          message.text,
                          style: TextStyle(
                            color: isMe
                                ? Colors.white
                                : AppColors.textPrimaryLight,
                            fontSize: 14.5,
                            height: 1.45,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              message.time,
                              style: TextStyle(
                                fontSize: 10,
                                fontWeight: FontWeight.w500,
                                color: isMe
                                    ? Colors.white.withValues(alpha: 0.65)
                                    : AppColors.textSecondaryLight.withValues(
                                        alpha: 0.45,
                                      ),
                              ),
                            ),
                            if (isMe) ...[
                              const SizedBox(width: 4),
                              Icon(
                                Icons.done_all_rounded,
                                color: Colors.white.withValues(alpha: 0.65),
                                size: 13,
                              ),
                            ],
                          ],
                        ),
                      ],
                    ),
                  ),
                  // Reaction badge
                  if (message.reaction != null)
                    Positioned(
                      bottom: -10,
                      right: isMe ? 8 : null,
                      left: isMe ? null : 8,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 6,
                          vertical: 3,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(10),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.08),
                              blurRadius: 6,
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),
                        child: Text(
                          message.reaction!,
                          style: const TextStyle(fontSize: 13),
                        ),
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 14), // space for reaction badge
            ],
          ),
        ],
      ),
    );
  }
}

// ─── COLLAB CARD ───────────────────────────────────────────────

class _CollabCard extends StatelessWidget {
  final _Message message;
  const _CollabCard({required this.message});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 4),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.primary.withValues(alpha: 0.15)),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withValues(alpha: 0.08),
            blurRadius: 16,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              gradient: AppColors.primaryGradient,
              borderRadius: BorderRadius.circular(14),
            ),
            child: const Icon(
              Icons.movie_creation_rounded,
              color: Colors.white,
              size: 22,
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Collaboration Proposal',
                  style: TextStyle(
                    color: AppColors.textPrimaryLight,
                    fontWeight: FontWeight.w800,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  'Tap to view details and respond',
                  style: TextStyle(
                    color: AppColors.textSecondaryLight.withValues(alpha: 0.6),
                    fontSize: 12,
                  ),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    _CollabAction(label: 'Accept', isPrimary: true),
                    const SizedBox(width: 8),
                    _CollabAction(label: 'Decline', isPrimary: false),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _CollabAction extends StatelessWidget {
  final String label;
  final bool isPrimary;
  const _CollabAction({required this.label, required this.isPrimary});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {},
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
        decoration: BoxDecoration(
          gradient: isPrimary ? AppColors.primaryGradient : null,
          color: isPrimary ? null : AppColors.backgroundLight,
          borderRadius: BorderRadius.circular(8),
          border: isPrimary
              ? null
              : Border.all(color: AppColors.border.withValues(alpha: 0.7)),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: isPrimary ? Colors.white : AppColors.textSecondaryLight,
            fontWeight: FontWeight.w700,
            fontSize: 12,
          ),
        ),
      ),
    );
  }
}

// ─── DATE SEPARATOR ────────────────────────────────────────────

class _DateSeparator extends StatelessWidget {
  final String label;
  const _DateSeparator({required this.label});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: Row(
        children: [
          Expanded(
            child: Container(
              height: 1,
              color: AppColors.border.withValues(alpha: 0.4),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: AppColors.border.withValues(alpha: 0.6),
                ),
              ),
              child: Text(
                label,
                style: TextStyle(
                  color: AppColors.textSecondaryLight.withValues(alpha: 0.55),
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 0.5,
                ),
              ),
            ),
          ),
          Expanded(
            child: Container(
              height: 1,
              color: AppColors.border.withValues(alpha: 0.4),
            ),
          ),
        ],
      ),
    );
  }
}

// ─── SHARED COMPONENTS ─────────────────────────────────────────

class _AppBarAction extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;
  const _AppBarAction({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 38,
        height: 38,
        decoration: BoxDecoration(
          color: AppColors.backgroundLight,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppColors.border.withValues(alpha: 0.5)),
        ),
        child: Icon(icon, color: AppColors.textPrimaryLight, size: 19),
      ),
    );
  }
}

class _SendButton extends StatelessWidget {
  final VoidCallback onTap;
  const _SendButton({required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 46,
        height: 46,
        decoration: BoxDecoration(
          gradient: AppColors.primaryGradient,
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: AppColors.primary.withValues(alpha: 0.3),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: const Icon(Icons.send_rounded, color: Colors.white, size: 20),
      ),
    );
  }
}
