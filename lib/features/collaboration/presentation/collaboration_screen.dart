import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_colors.dart';

class CollaborationScreen extends StatefulWidget {
  const CollaborationScreen({super.key});

  @override
  State<CollaborationScreen> createState() => _CollaborationScreenState();
}

class _CollaborationScreenState extends State<CollaborationScreen> {
  String _selectedCategory = 'All';

  final List<String> _categories = [
    'All',
    'Direction',
    'Actors',
    'Crew',
    'Music',
    'VFX',
    'Marketing',
  ];

  final List<Map<String, dynamic>> _people = [
    {
      'id': 'user_1',
      'name': 'SARAH JENKINS',
      'role': 'CINEMATOGRAPHER',
      'category': 'Crew',
      'image': 'https://i.pravatar.cc/300?img=32',
      'rating': '4.9',
      'match': '98%',
    },
    {
      'id': 'user_2',
      'name': 'MARCUS THORNE',
      'role': 'FILM DIRECTOR',
      'category': 'Direction',
      'image': 'https://i.pravatar.cc/300?img=12',
      'rating': '4.8',
      'match': '95%',
    },
    {
      'id': 'user_3',
      'name': 'ELENA VANCE',
      'role': 'LEAD ACTRESS',
      'category': 'Actors',
      'image': 'https://i.pravatar.cc/300?img=26',
      'rating': '4.7',
      'match': '92%',
    },
    {
      'id': 'user_4',
      'name': 'DAVID CHOI',
      'role': 'VFX ARTIST',
      'category': 'VFX',
      'image': 'https://i.pravatar.cc/300?img=33',
      'rating': '4.9',
      'match': '97%',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            floating: true,
            backgroundColor: AppColors.backgroundLight.withOpacity(0.8),
            elevation: 0,
            title: const Text(
              'DISCOVER',
              style: TextStyle(
                color: AppColors.textPrimaryLight,
                fontWeight: FontWeight.w900,
                letterSpacing: 4,
                fontSize: 18,
              ),
            ),
            actions: [
              IconButton(
                icon: const Icon(
                  Icons.search,
                  color: AppColors.textPrimaryLight,
                ),
                onPressed: () {},
              ),
              IconButton(
                icon: const Icon(
                  Icons.filter_list,
                  color: AppColors.textPrimaryLight,
                ),
                onPressed: () {},
              ),
            ],
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 16),
                  _buildCategorySelector(),
                  const SizedBox(height: 32),
                  _buildSectionTitle('CREATIVE PROFESSIONALS'),
                  const SizedBox(height: 20),
                  _buildPeopleList(),
                  const SizedBox(height: 100),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCategorySelector() {
    return SizedBox(
      height: 44,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        clipBehavior: Clip.none,
        itemCount: _categories.length,
        itemBuilder: (context, index) {
          final category = _categories[index];
          final isSelected = _selectedCategory == category;
          return GestureDetector(
            onTap: () => setState(() => _selectedCategory = category),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              margin: const EdgeInsets.only(right: 12),
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
              decoration: BoxDecoration(
                color: isSelected ? AppColors.primary : AppColors.surfaceLight,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: isSelected ? AppColors.primary : AppColors.border,
                ),
                boxShadow: isSelected
                    ? [
                        BoxShadow(
                          color: AppColors.primary.withOpacity(0.3),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                      ]
                    : [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.02),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                      ],
              ),
              child: Text(
                category.toUpperCase(),
                style: TextStyle(
                  color: isSelected
                      ? Colors.white
                      : AppColors.textSecondaryLight,
                  fontWeight: FontWeight.bold,
                  fontSize: 11,
                  letterSpacing: 1.2,
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            color: AppColors.textPrimaryLight,
            fontWeight: FontWeight.w900,
            letterSpacing: 2,
            fontSize: 12,
          ),
        ),
        const SizedBox(height: 8),
        Container(width: 30, height: 2, color: AppColors.primary),
      ],
    );
  }

  Widget _buildPeopleList() {
    final filteredPeople = _selectedCategory == 'All'
        ? _people
        : _people.where((p) => p['category'] == _selectedCategory).toList();

    if (filteredPeople.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.only(top: 100),
          child: Column(
            children: [
              Icon(Icons.person_search, size: 64, color: AppColors.border),
              const SizedBox(height: 16),
              Text(
                'No collaborators found in this category',
                style: TextStyle(color: AppColors.textSecondaryLight),
              ),
            ],
          ),
        ),
      );
    }

    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: filteredPeople.length,
      itemBuilder: (context, index) {
        final person = filteredPeople[index];
        return GestureDetector(
          onTap: () => context.push('/user/${person['id']}'),
          child: Container(
            margin: const EdgeInsets.only(bottom: 20),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.surfaceLight,
              borderRadius: BorderRadius.circular(24),
              border: Border.all(color: AppColors.border),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.02),
                  blurRadius: 20,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: Row(
              children: [
                Hero(
                  tag: 'person_${person['id']}',
                  child: Container(
                    width: 80,
                    height: 80,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      image: DecorationImage(
                        image: NetworkImage(person['image']),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 20),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            person['name'],
                            style: const TextStyle(
                              color: AppColors.textPrimaryLight,
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: AppColors.primary.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Text(
                              person['match'],
                              style: const TextStyle(
                                color: AppColors.primary,
                                fontSize: 10,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text(
                        person['role'],
                        style: TextStyle(
                          color: AppColors.primary.withOpacity(0.7),
                          fontSize: 11,
                          fontWeight: FontWeight.w900,
                          letterSpacing: 1,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          _buildMiniStat(Icons.star_rounded, person['rating']),
                          const SizedBox(width: 16),
                          _buildMiniStat(
                            Icons.verified_user_rounded,
                            person['category'],
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildMiniStat(IconData icon, String value) {
    return Row(
      children: [
        Icon(
          icon,
          color: AppColors.textSecondaryLight.withOpacity(0.4),
          size: 14,
        ),
        const SizedBox(width: 4),
        Text(
          value,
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
