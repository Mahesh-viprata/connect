import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_colors.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _navigateToNext();
  }

  void _navigateToNext() async {
    await Future.delayed(const Duration(seconds: 3));
    if (mounted) {
      // Redirecting directly to Home screen as requested
      context.go('/home');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(gradient: AppColors.primaryGradient),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Logo Animation
            const Icon(Icons.movie_filter, size: 100, color: Colors.white)
                .animate()
                .fadeIn(duration: 500.ms)
                .scale(
                  delay: 500.ms,
                  duration: 500.ms,
                  curve: Curves.elasticOut,
                ),

            const SizedBox(height: 24),

            // App Name Animation
            Text(
                  'MOVIE MAFIA',
                  style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                    color: Colors.white,
                    letterSpacing: 4,
                  ),
                )
                .animate()
                .fadeIn(delay: 1000.ms, duration: 500.ms)
                .moveY(begin: 20, end: 0, delay: 1000.ms, duration: 500.ms),

            const SizedBox(height: 8),

            Text(
              'Creative Collaborators Network',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: Colors.white.withOpacity(0.8),
              ),
            ).animate().fadeIn(delay: 1500.ms),
          ],
        ),
      ),
    );
  }
}
