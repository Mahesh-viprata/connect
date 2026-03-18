import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../core/theme/app_colors.dart';

class ExploreScreen extends StatefulWidget {
  const ExploreScreen({super.key});

  @override
  State<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Using a Material-backed Container instead of Scaffold for stability
    return Material(
      color: Colors.white,
      child: SafeArea(
        child: Column(
          children: [
            _buildHeader(),
            Expanded(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                child: Column(
                  children: [
                    const SizedBox(height: 8),
                    _buildSearchBar(),
                    const SizedBox(height: 20),
                    _buildTrendingSection(),
                    const SizedBox(height: 20),
                    _buildTabContent(),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _buildSpecialIcon(Icons.palette_outlined),
          _buildCenterTitle(),
          _buildSpecialIcon(Icons.notifications_none_rounded, hasBadge: true),
        ],
      ),
    );
  }

  Widget _buildSpecialIcon(IconData icon, {bool hasBadge = true}) {
    return Stack(
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Colors.grey.withOpacity(0.05),
            shape: BoxShape.circle,
          ),
          child: Icon(icon, color: AppColors.textPrimaryLight, size: 24),
        ),
        if (hasBadge)
          Positioned(
            right: 4,
            top: 4,
            child: Container(
              width: 8,
              height: 8,
              decoration: BoxDecoration(
                color: AppColors.error,
                shape: BoxShape.circle,
                border: Border.all(color: Colors.white, width: 1.5),
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildCenterTitle() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        const Text(
          'Broadcasts',
          style: TextStyle(
            color: AppColors.primary,
            fontWeight: FontWeight.w900,
            fontSize: 20,
            letterSpacing: -0.5,
          ),
        ),
        Text(
          'Week 12 • Mon • July 22-29',
          style: TextStyle(
            color: AppColors.textSecondaryLight.withOpacity(0.7),
            fontSize: 10,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  Widget _buildSearchBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Container(
        height: 54,
        decoration: BoxDecoration(
          color: Colors.grey.withOpacity(0.03),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.grey.withOpacity(0.1)),
        ),
        child: const TextField(
          decoration: InputDecoration(
            hintText: 'Looking for something?',
            hintStyle: TextStyle(
              color: AppColors.textSecondaryLight,
              fontSize: 16,
              fontWeight: FontWeight.w400,
            ),
            prefixIcon: Icon(
              Icons.search_rounded,
              color: AppColors.textPrimaryLight,
              size: 28,
            ),
            suffixIcon: Padding(
              padding: EdgeInsets.only(right: 8),
              child: Icon(
                Icons.tune_rounded,
                color: AppColors.textPrimaryLight,
                size: 24,
              ),
            ),
            border: InputBorder.none,
            contentPadding: EdgeInsets.symmetric(vertical: 16),
          ),
        ),
      ),
    );
  }

  Widget _buildTrendingSection() {
    final trendingItems = [
      {
        'image':
            // 'https://images.unsplash.com/photo-1541250848049-b4f71413cc30?w=400',
            'https://images.unsplash.com/photo-1494790108377-be9c29b29330?w=500&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8NHx8cHJvZmlsZXxlbnwwfHwwfHx8MA%3D%3D?w400',
        'name': 'Jane Coo...',
        'avatar': 'https://i.pravatar.cc/300?img=1',
      },
      {
        'image':
            'https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=400',
        'name': 'Esther war...',
        'avatar': 'https://i.pravatar.cc/300?img=2',
      },
      {
        'image':
            'https://images.unsplash.com/photo-1517841905240-472988babdf9?w=400',
        'name': 'Wade Wa...',
        'avatar': 'https://i.pravatar.cc/300?img=3',
      },
      {
        'image':
            'https://images.unsplash.com/photo-1504674900247-0877df9cc836?w=400',
        'name': 'Tasty Bites',
        'avatar': 'https://i.pravatar.cc/300?img=4',
      },
      {
        'image':
            'https://images.unsplash.com/photo-1522202176988-66273c2fd55f?w=400',
        'name': 'Creative',
        'avatar': 'https://i.pravatar.cc/300?img=5',
      },
      {
        'image':
            'https://images.unsplash.com/photo-1544005313-94ddf0286df2?w=400',
        'name': 'Creative',
        'avatar': 'https://i.pravatar.cc/300?img=5',
      },
      {
        'image':
            'https://images.unsplash.com/photo-1541823709867-1b206113eafd?w=400',
        'name': 'Creative',
        'avatar': 'https://i.pravatar.cc/300?img=5',
      },
    ];

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(
                    Icons.bolt_outlined,
                    color: AppColors.primary,
                    size: 22,
                  ),
                  const SizedBox(width: 6),
                  const Text(
                    'Trending Broadcasts',
                    style: TextStyle(
                      color: AppColors.textPrimaryLight,
                      fontWeight: FontWeight.bold,
                      fontSize: 17,
                    ),
                  ),
                ],
              ),
              const Text(
                'See all',
                style: TextStyle(
                  color: AppColors.primary,
                  fontWeight: FontWeight.w600,
                  fontSize: 14,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        SizedBox(
          height: 190,
          child: ListView.builder(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            scrollDirection: Axis.horizontal,
            physics: const BouncingScrollPhysics(),
            itemCount: trendingItems.length,
            itemBuilder: (context, index) {
              return _buildTrendingCard(trendingItems[index], index);
            },
          ),
        ),
      ],
    );
  }

  Widget _buildTrendingCard(Map<String, String> item, int index) {
    return Container(
          width: 135,
          margin: const EdgeInsets.only(right: 12),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: AppColors.primary, width: 2),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: Stack(
              children: [
                Positioned.fill(
                  child: Image.network(item['image']!, fit: BoxFit.cover),
                ),
                const Positioned(
                  top: 8,
                  left: 8,
                  child: Icon(
                    Icons.play_arrow_rounded,
                    color: Colors.white,
                    size: 24,
                  ),
                ),
                Positioned(
                  bottom: 0,
                  left: 0,
                  right: 0,
                  child: _buildTrendingCardInfo(item),
                ),
              ],
            ),
          ),
        )
        .animate()
        .fadeIn(delay: (index * 50).ms)
        .scale(begin: const Offset(0.9, 0.9), curve: Curves.easeOutBack);
  }

  Widget _buildTrendingCardInfo(Map<String, String> item) {
    return Container(
      padding: const EdgeInsets.all(8),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
            color: Colors.black.withOpacity(0.3),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 8,
                  backgroundImage: NetworkImage(item['avatar']!),
                ),
                const SizedBox(width: 4),
                Expanded(
                  child: Text(
                    item['name']!,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 9,
                      fontWeight: FontWeight.w600,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                const Icon(
                  Icons.check_circle,
                  color: AppColors.primaryLight,
                  size: 10,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTabContent() {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            children: [
              Expanded(
                child: TabBar(
                  controller: _tabController,
                  isScrollable: true,
                  labelPadding: const EdgeInsets.only(right: 32),
                  indicator: const UnderlineTabIndicator(
                    borderSide: BorderSide(
                      width: 3.0,
                      color: AppColors.primary,
                    ),
                    insets: EdgeInsets.only(right: 32),
                  ),
                  dividerColor: Colors.transparent,
                  labelColor: AppColors.textPrimaryLight,
                  unselectedLabelColor: AppColors.textSecondaryLight
                      .withOpacity(0.4),
                  labelStyle: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                  unselectedLabelStyle: const TextStyle(
                    fontWeight: FontWeight.w500,
                    fontSize: 16,
                  ),
                  tabs: const [
                    Tab(text: 'Following'),
                    Tab(text: 'Near You'),
                    Tab(text: 'Interests'),
                  ],
                ),
              ),
              const Icon(
                Icons.filter_center_focus_outlined,
                color: Colors.grey,
                size: 24,
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        // Standard Column instead of shrink-wrapped ListView for stability
        Column(children: [_buildFeedCard(), _buildFeedCard()]),
      ],
    );
  }

  Widget _buildFeedCard() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(24),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.04),
              blurRadius: 20,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildFeedCardHeader(),
            _buildFeedCardVideo(),
            _buildFeedCardCaption(),
          ],
        ),
      ),
    ).animate().fadeIn(duration: 400.ms).moveY(begin: 20, end: 0);
  }

  Widget _buildFeedCardHeader() {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          const CircleAvatar(
            radius: 22,
            backgroundImage: NetworkImage('https://i.pravatar.cc/300?img=6'),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  children: [
                    const Flexible(
                      child: Text(
                        'Green For...',
                        style: TextStyle(
                          fontWeight: FontWeight.w800,
                          fontSize: 16,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    const SizedBox(width: 4),
                    const Icon(
                      Icons.stars_rounded,
                      color: Colors.yellow,
                      size: 16,
                    ),
                    const SizedBox(width: 4),
                    const Flexible(
                      child: Text(
                        'and Wade...',
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 13,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    const SizedBox(width: 4),
                    const Icon(
                      Icons.check_circle,
                      color: AppColors.primary,
                      size: 16,
                    ),
                  ],
                ),
                const SizedBox(height: 2),
                Row(
                  children: [
                    const Text(
                      'Open now',
                      style: TextStyle(
                        color: AppColors.success,
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Flexible(
                      child: Text(
                        ' • 12km • Updated 2hrs ago',
                        style: TextStyle(
                          color: AppColors.textSecondaryLight.withOpacity(0.6),
                          fontSize: 11,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          _buildFollowButton(),
          const Icon(
            Icons.more_vert_rounded,
            color: AppColors.textSecondaryLight,
          ),
        ],
      ),
    );
  }

  Widget _buildFollowButton() {
    return Container(
      margin: const EdgeInsets.only(left: 8, right: 8),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.withOpacity(0.2)),
      ),
      child: const Text(
        'Follow',
        style: TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.bold,
          color: AppColors.textPrimaryLight,
        ),
      ),
    );
  }

  Widget _buildFeedCardVideo() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: Stack(
          alignment: Alignment.center,
          children: [
            Image.network(
              'https://images.unsplash.com/photo-1556910103-1c02745aae4d?w=800',
              height: 240,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.black.withOpacity(0.1),
                shape: BoxShape.circle,
                border: Border.all(color: Colors.white24),
              ),
              child: const Icon(
                Icons.play_arrow_rounded,
                color: Colors.white,
                size: 40,
              ),
            ),
            Positioned(
              bottom: 12,
              right: 12,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 5,
                ),
                decoration: BoxDecoration(
                  color: Colors.black.withOpacity(0.7),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Text(
                  '03:16',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
            Positioned(
              top: 12,
              right: 12,
              child: Icon(
                Icons.sensors_rounded,
                color: Colors.white.withOpacity(0.6),
                size: 20,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFeedCardCaption() {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Text(
        'Lightweight, hydrating, and gives you that glass-skin glow. No stickiness, no drama, just pure radiance. ✨',
        style: TextStyle(
          color: AppColors.textPrimaryLight.withOpacity(0.8),
          fontSize: 14,
          height: 1.5,
        ),
      ),
    );
  }
}
