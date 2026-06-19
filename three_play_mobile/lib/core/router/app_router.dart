import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../../core/supabase_client.dart';
import '../../main.dart';
import '../../features/auth/login_screen.dart';
import '../../features/discover/discover_screen.dart';
import '../../features/onboarding/onboarding_screen.dart';
import '../../features/matches/matches_screen.dart';
import '../../features/matches/chat_screen.dart';
import '../../features/profile/profile_screen.dart';
import '../../features/profile/edit_profile_screen.dart';
import '../../features/profile/verification_screen.dart';
import '../../shared/models/profile_model.dart';

/// Listens to Supabase auth changes and triggers router refresh.
final _authListenableProvider = Provider<ValueNotifier<AuthState?>>((ref) {
  final notifier = ValueNotifier<AuthState?>(null);
  supabase.auth.onAuthStateChange.listen((state) {
    notifier.value = state;
  });
  return notifier;
});

final routerProvider = Provider<GoRouter>((ref) {
  final authNotifier = ref.watch(_authListenableProvider);

  return GoRouter(
    initialLocation: '/',
    refreshListenable: authNotifier,
    redirect: (context, state) async {
      final session = supabase.auth.currentSession;
      final isLoggedIn = session != null;
      final isOnAuth = state.matchedLocation == '/' ||
          state.matchedLocation == '/login';

      // Not logged in → send to welcome
      if (!isLoggedIn && !isOnAuth) return '/';

      // Logged in but on auth screens → check if they have a profile
      if (isLoggedIn && isOnAuth) {
        try {
          final profileData = await supabase
              .from('profiles')
              .select('id')
              .eq('user_id', session.user.id)
              .maybeSingle();
          if (profileData == null) return '/onboarding';
          return '/discover';
        } catch (_) {
          return '/onboarding';
        }
      }

      return null;
    },
    routes: [
      GoRoute(
        path: '/',
        builder: (context, state) => const WelcomeScreen(),
      ),
      GoRoute(
        path: '/login',
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: '/onboarding',
        builder: (context, state) => const OnboardingScreen(),
      ),
      GoRoute(
        path: '/discover',
        builder: (context, state) => const DiscoverScreen(),
      ),
      GoRoute(
        path: '/matches',
        builder: (context, state) => const MatchesScreen(),
      ),
      GoRoute(
        path: '/chat',
        builder: (context, state) {
          final extra = state.extra as Map<String, dynamic>;
          return ChatScreen(
            matchId: extra['matchId'] as String,
            otherProfile: extra['profile'] as ProfileModel,
          );
        },
      ),
      GoRoute(
        path: '/profile',
        builder: (context, state) => const ProfileScreen(),
      ),
      GoRoute(
        path: '/profile/edit',
        builder: (context, state) => const EditProfileScreen(),
      ),
      GoRoute(
        path: '/profile/verify',
        builder: (context, state) => const VerificationScreen(),
      ),
    ],
  );
});
