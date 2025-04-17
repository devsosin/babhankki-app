import 'package:babhankki_app/screens/home_screen.dart';
import 'package:babhankki_app/screens/matching_screen.dart';
import 'package:babhankki_app/screens/meeting_screen.dart';
import 'package:babhankki_app/screens/mypage_screen.dart';
import 'package:babhankki_app/screens/notification_screen.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:babhankki_app/screens/login_screen.dart';
import 'package:babhankki_app/screens/splash_screen.dart';
import 'package:babhankki_app/screens/onboarding_screen.dart';

class AppRouter {
  static final router = GoRouter(
    initialLocation: '/splash',
    routes: [
      GoRoute(
        path: '/splash',
        builder: (context, state) => const SplashScreen(),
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
        path: '/',
        builder: (context, state) => const HomeScreen(),
      ),
      GoRoute(
        path: '/meeting',
        builder: (context, state) => MeetingScreen(),
      ),
      GoRoute(
        path: '/matching',
        builder: (context, state) => MatchingScreen(),
      ),
      GoRoute(
        path: '/mypage',
        builder: (context, state) => MypageScreen(),
      ),
      GoRoute(
        path: '/notification',
        builder: (context, state) => NotificationScreen(),
      ),
    ],
  );
}
