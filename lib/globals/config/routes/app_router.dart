import 'package:babhankki_app/screens/room/pages/question_page.dart';
import 'package:babhankki_app/screens/room/pages/secret_page.dart';
import 'package:go_router/go_router.dart';
import 'package:babhankki_app/screens/content_room_screen.dart';
import 'package:babhankki_app/screens/home/home_screen.dart';
import 'package:babhankki_app/screens/matching/matching_screen.dart';
import 'package:babhankki_app/screens/meeting_screen.dart';
import 'package:babhankki_app/screens/mypage_screen.dart';
import 'package:babhankki_app/screens/notification/notification_screen.dart';
import 'package:babhankki_app/screens/personal/personal_screen.dart';
import 'package:babhankki_app/screens/room/room_screen.dart';
import 'package:babhankki_app/screens/login_screen.dart';
import 'package:babhankki_app/screens/splash_screen.dart';
import 'package:babhankki_app/screens/onboarding_screen.dart';
import 'package:babhankki_app/screens/room/pages/selso_page.dart';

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
      GoRoute(
        path: '/personal',
        builder: (context, state) => PersonalScreen(),
      ),
      GoRoute(
        path: '/room/:roomId',
        // roomId 파라미터 받아오기
        builder: (context, state) => RoomScreen(
          roomId: int.parse(state.pathParameters['roomId']!),
        ),
      ),
      GoRoute(
        path: '/room/:roomId/selso',
        builder: (context, state) => SelsoPage(
          roomId: int.parse(state.pathParameters['roomId']!),
        ),
      ),
      GoRoute(
        path: '/room/:roomId/secret',
        builder: (context, state) => SecretPage(
          roomId: int.parse(state.pathParameters['roomId']!),
        ),
      ),
      GoRoute(
        path: '/room/:roomId/question',
        builder: (context, state) => QuestionPage(
          roomId: int.parse(state.pathParameters['roomId']!),
        ),
      ),
    ],
  );
}
