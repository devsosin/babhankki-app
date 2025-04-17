import 'package:babhankki_app/screens/home_screen.dart';
import 'package:babhankki_app/screens/login_screen.dart';
import 'package:babhankki_app/services/profile/profile_service.dart';
import 'package:flutter/material.dart';
import 'package:babhankki_app/core/storage/local_storage.dart';
import 'package:go_router/go_router.dart';
import 'package:babhankki_app/globals/config/theme/app_theme.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class SplashScreen extends ConsumerStatefulWidget {
  const SplashScreen({Key? key}) : super(key: key);

  // final LocalStorage localStorage;

  @override
  _SplashScreenState createState() => _SplashScreenState();
}

class _SplashScreenState extends ConsumerState<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<Color?> _bgAnimation;
  late Animation<double> _logoFadeAnimation;
  late Animation<Offset> _logoSlideAnimation;
  late Animation<Offset> _textSlideAnimation;
  late Animation<Color?> _textColorAnimation;

  ProfileService? profileService;

  late LocalStorage localStorage;

  @override
  void initState() {
    super.initState();

    _controller =
        AnimationController(duration: const Duration(seconds: 3), vsync: this);

    // Stage 3: 배경색 애니메이션 (0.5 ~ 1.0 normalized, 총 1초)
    _bgAnimation = ColorTween(
            begin: Colors.white, end: AppTheme.lightTheme.colorScheme.primary)
        .animate(CurvedAnimation(
            parent: _controller,
            curve: const Interval(0.6, 0.8, curve: Curves.easeInOut)));

    // Stage 2: 로고 애니메이션 (0.25 ~ 0.5 normalized, 0.5초)
    _logoFadeAnimation = TweenSequence<double>([
      TweenSequenceItem(tween: ConstantTween<double>(0.0), weight: 30),
      TweenSequenceItem(
          tween: Tween<double>(begin: 0.0, end: 1.0)
              .chain(CurveTween(curve: Curves.easeIn)),
          weight: 20),
      TweenSequenceItem(
          tween: Tween<double>(begin: 1.0, end: 0.0)
              .chain(CurveTween(curve: Curves.easeInOut)),
          weight: 10),
      TweenSequenceItem(tween: ConstantTween<double>(0.0), weight: 40),
    ]).animate(_controller);

    _logoSlideAnimation =
        Tween<Offset>(begin: Offset.zero, end: const Offset(-0.4, 0)).animate(
            CurvedAnimation(
                parent: _controller,
                curve: const Interval(0.3, 0.5, curve: Curves.easeInOut)));

    _textSlideAnimation = TweenSequence<Offset>([
      TweenSequenceItem(tween: ConstantTween<Offset>(Offset.zero), weight: 30),
      TweenSequenceItem(
          tween: Tween<Offset>(begin: Offset.zero, end: const Offset(0.4, 0))
              .chain(CurveTween(curve: Curves.easeInOut)),
          weight: 20),
      TweenSequenceItem(
          tween: ConstantTween<Offset>(const Offset(0.4, 0)), weight: 10),
      TweenSequenceItem(
          tween: Tween<Offset>(begin: const Offset(0.4, 0), end: Offset.zero)
              .chain(CurveTween(curve: Curves.easeInOut)),
          weight: 20),
      TweenSequenceItem(tween: ConstantTween<Offset>(Offset.zero), weight: 30),
    ]).animate(_controller);
    _textColorAnimation = TweenSequence<Color?>([
      TweenSequenceItem(tween: ConstantTween<Color>(Colors.black), weight: 60),
      TweenSequenceItem(
          tween: ColorTween(begin: Colors.black, end: Colors.white),
          weight: 10),
      TweenSequenceItem(tween: ConstantTween<Color>(Colors.white), weight: 30),
    ]).animate(_controller);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      profileService = ref.read(profileServiceProvider);
    });

    _controller.forward().whenComplete(() {
      checkLoginStatus();
    });
  }

  Future<void> getLocalStorage() async {
    localStorage = await LocalStorage.getInstance();
  }

  Future<void> checkLoginStatus() async {
    // 로컬스토리지에서 토큰을 가져옵니다. (구현에 맞게 수정)
    await getLocalStorage();
    String? token = await localStorage.getString('authorization');

    if (token != null && token.isNotEmpty) {
      try {
        final profile = await profileService?.getProfile();
        // 프로필이 없는 경우 프로필 생성 페이지로 이동
        if (profile == null) {
          context.go('/meeting');
          return;
        }
        if (profile != null) {
          context.go('/');
          return;
        }
      } catch (e) {
        print('인증 실패: $e');
      }
    }

    context.go('/login');
    // for test
    // localStorage.remove('authorization');
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

// Stage 1: 각 글자 개별 애니메이션 (0.0 ~ 0.25 normalized, 0.5초 동안 진행)
  Widget buildAnimatedLetters() {
    final letters = ['밥', '한', '끼'];
    List<Widget> letterWidgets = [];
    const double totalStage1 = 0.3; // normalized duration for stage1
    final double letterInterval = totalStage1 / letters.length;

    for (int i = 0; i < letters.length; i++) {
      double start = letterInterval * i;
      double end = start + letterInterval;
      // 90도 회전 (0.25 turns)에서 회전 없이 (0.0 turns)로
      final slide = Tween<Offset>(begin: Offset(25.0, 0.0), end: Offset.zero)
          .animate(CurvedAnimation(
              parent: _controller,
              curve: Interval(start, end, curve: Curves.easeOut)));
      final rotation = Tween<double>(begin: 0.25, end: 0.0).animate(
          CurvedAnimation(
              parent: _controller,
              curve: Interval(start, end, curve: Curves.easeOut)));

      letterWidgets.add(
        SlideTransition(
          position: slide,
          child: RotationTransition(
            turns: rotation,
            child: Text(
              letters[i],
              style: TextStyle(
                  fontSize: 36,
                  fontWeight: FontWeight.bold,
                  color: _textColorAnimation.value),
            ),
          ),
        ),
      );
    }

    // Stage 2: 전체 텍스트 그룹을 오른쪽으로 이동시키는 애니메이션 적용
    return SlideTransition(
      position: _textSlideAnimation,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: letterWidgets,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return Scaffold(
          backgroundColor: _bgAnimation.value ?? Colors.white,
          body: Center(
            child: Stack(
              alignment: Alignment.center,
              children: [
                // 로고: Stage 2에서 슬라이드와 페이드 인 효과로 등장
                SlideTransition(
                  position: _logoSlideAnimation,
                  child: FadeTransition(
                    opacity: _logoFadeAnimation,
                    child: Image.asset(
                      'assets/icons/logo.png',
                      width: 100,
                      height: 100,
                    ),
                  ),
                ),
                // '밥한끼' 텍스트 그룹
                buildAnimatedLetters(),
              ],
            ),
          ),
        );
      },
    );
  }
}
