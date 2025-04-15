import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:babhankki_app/screens/login_screen.dart';
import 'package:babhankki_app/screens/onboarding_screen.dart';

class AppRouter {
  static final router = GoRouter(
    initialLocation: '/login',
    routes: [
      GoRoute(
        path: '/login',
        builder: (context, state) => LoginScreen(),
      ),
      GoRoute(
        path: '/onboarding',
        builder: (context, state) => const OnboardingScreen(),
      ),
      GoRoute(
        path: '/',
        builder: (context, state) => const Scaffold(
          body: Center(
            child: Text('홈 화면'),
          ),
        ),
      ),
    ],
  );
}
