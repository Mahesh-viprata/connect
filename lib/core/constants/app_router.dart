import 'package:go_router/go_router.dart';
import '../../features/auth/presentation/splash_screen.dart';
import '../../features/auth/presentation/login_screen.dart';
import '../../features/auth/presentation/register_screen.dart';
import '../../features/onboarding/presentation/taste_match_quiz_screen.dart';
import '../../features/home/presentation/home_screen.dart';
import '../../features/home/presentation/main_navigation.dart';
import '../../features/home/presentation/matches_list_screen.dart';
import '../../features/profile/presentation/profile_screen.dart';
import '../../features/profile/presentation/settings_screen.dart';
import '../../features/profile/presentation/edit_profile_screen.dart';
import '../../features/profile/presentation/public_profile_screen.dart';
import '../../features/chat/presentation/chat_list_screen.dart';
import '../../features/chat/presentation/individual_chat_screen.dart';
import '../../features/collaboration/presentation/collaboration_screen.dart';
import '../../features/explore/presentation/explore_screen.dart';

class AppRouter {
  static final router = GoRouter(
    initialLocation: '/splash',
    routes: [
      GoRoute(
        path: '/splash',
        name: 'splash',
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: '/login',
        name: 'login',
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: '/register',
        name: 'register',
        builder: (context, state) => const RegisterScreen(),
      ),
      GoRoute(
        path: '/taste-match-quiz',
        name: 'quiz',
        builder: (context, state) => const TasteMatchQuizScreen(),
      ),

      // Main App Shell
      ShellRoute(
        builder: (context, state, child) => MainNavigation(child: child),
        routes: [
          GoRoute(
            path: '/home',
            name: 'home',
            builder: (context, state) => const HomeScreen(),
          ),
          GoRoute(
            path: '/explore',
            name: 'explore',
            builder: (context, state) => const ExploreScreen(),
          ),
          GoRoute(
            path: '/collaborations',
            name: 'collaborations',
            builder: (context, state) => const CollaborationScreen(),
          ),
          GoRoute(
            path: '/chats',
            name: 'chats',
            builder: (context, state) => const ChatListScreen(),
          ),
          GoRoute(
            path: '/profile',
            name: 'profile',
            builder: (context, state) => const ProfileScreen(),
          ),
        ],
      ),

      GoRoute(
        path: '/settings',
        name: 'settings',
        builder: (context, state) => const SettingsScreen(),
      ),

      GoRoute(
        path: '/edit-profile',
        name: 'edit_profile',
        builder: (context, state) => const EditProfileScreen(),
      ),

      GoRoute(
        path: '/matches',
        name: 'matches',
        builder: (context, state) => const MatchesListScreen(),
      ),

      GoRoute(
        path: '/user/:userId',
        name: 'public_profile',
        builder: (context, state) {
          final userId = state.pathParameters['userId']!;
          return PublicProfileScreen(userId: userId);
        },
      ),

      GoRoute(
        path: '/chat/:chatId',
        name: 'individual_chat',
        builder: (context, state) {
          final chatId = state.pathParameters['chatId']!;
          return IndividualChatScreen(chatId: chatId);
        },
      ),
    ],
  );
}
