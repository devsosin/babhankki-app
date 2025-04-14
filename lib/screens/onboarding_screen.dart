// lib/screens/onboarding_screen.dart
import 'package:babhankki_app/components/responsive_button.dart';
import 'package:babhankki_app/config/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:easy_localization/easy_localization.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({Key? key}) : super(key: key);

  @override
  _OnboardingScreenState createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  late PageController _pageController;
  int _currentPage = 0;
  int _maxPage = 5;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  // 버튼을 누르면 현재 페이지가 마지막인지 판단하여
  // 마지막이 아니면 다음 페이지로, 마지막이면 홈 화면으로 이동합니다.
  void _onNextPressed() {
    if (_currentPage < _maxPage - 1) {
      _pageController.nextPage(
          duration: const Duration(milliseconds: 300), curve: Curves.easeInOut);
    } else {
      // 마지막 페이지: 홈 화면으로 전환 (go_router의 context.go 사용)
      context.go('/');
    }
  }

  // 각 온보딩 페이지 위젯 구성
  Widget _buildPage(int index) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 32.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // 가운데 아이콘 이미지
          // 절대 가운데 위치
          Expanded(
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const SizedBox(height: 72),
                  Image.asset(
                    'assets/images/onboarding/${index + 1}.png',
                    width: 120,
                    height: 120,
                    fit: BoxFit.contain,
                  ),
                ],
              ),
            ),
          ),
          // 제목, 설명 텍스트와 버튼
          Column(
            children: [
              Text(
                'onBoarding.${index.toString()}.title'.tr(),
                style:
                    const TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
              Text(
                'onBoarding.${index.toString()}.description'.tr(),
                style: const TextStyle(fontSize: 16),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 72),
              ResponsiveButton(
                onPressed: _onNextPressed,
                height: 58,
                baseFontSize: 18,
                text: index == _maxPage - 1
                    ? 'button.start'.tr()
                    : 'button.next'.tr(),
                backgroundColor: AppTheme.lightTheme.colorScheme.primary,
                textColor: Colors.white,
              ),
            ],
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: PageView.builder(
          controller: _pageController,
          itemCount: _maxPage,
          onPageChanged: (int page) {
            setState(() {
              _currentPage = page;
            });
          },
          itemBuilder: (context, index) {
            return _buildPage(index);
          },
        ),
      ),
    );
  }
}
