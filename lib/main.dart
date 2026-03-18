import 'package:flutter/material.dart';
import 'core/theme/app_theme.dart';
import 'core/constants/app_router.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MovieMafiaApp());
}

class MovieMafiaApp extends StatelessWidget {
  const MovieMafiaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Movie Mafia',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme, // Default to light, can be switched later
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.light,
      routerConfig: AppRouter.router,
    );
  }
}
