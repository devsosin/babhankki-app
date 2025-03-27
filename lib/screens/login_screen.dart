import 'package:flutter/material.dart';
import './phone_verification_screen.dart';
import './home_screen.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      '저녁 한 끼, 새로운 이야기',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        height: 22 / 16,
                        letterSpacing: -0.25,
                        color: Color(0xFF424242),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      '밥한끼',
                      style: TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.w700,
                        height: 36 / 26,
                        letterSpacing: -0.01,
                        color: Colors.black,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                children: [
                  _buildLoginButton(
                    '구글로 시작하기',
                    'assets/icons/google_logo.png',
                    Colors.white,
                    Colors.black,
                    context,
                    border: Border.all(color: Color(0xFFE0E0E0)),
                  ),
                  const SizedBox(height: 12),
                  _buildLoginButton(
                    '카카오톡으로 시작하기',
                    'assets/icons/kakaotalk.png',
                    Color(0xFFFEE500),
                    Colors.black,
                    context,
                  ),
                  const SizedBox(height: 12),
                  _buildLoginButton(
                    '네이버로 시작하기',
                    'assets/icons/naver_logo.png',
                    Color(0xFF03C75A),
                    Colors.white,
                    context,
                  ),
                  const SizedBox(height: 12),
                  _buildLoginButton(
                    '휴대폰 번호로 시작하기',
                    'assets/icons/call_logo.png',
                    Color(0xFF89715F),
                    Colors.white,
                    context,
                    isPhone: true,
                  ),
                  const SizedBox(height: 48),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLoginButton(
    String text,
    String iconPath,
    Color color,
    Color textColor,
    BuildContext context, {
    BoxBorder? border,
    bool isPhone = false,
  }) {
    return Container(
      width: double.infinity,
      height: 48,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(16),
        border: border,
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: () {
            if (isPhone) {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => PhoneVerificationScreen(),
                ),
              );
            } else if (text == '네이버로 시작하기') {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => HomeScreen()),
              );
            } else {
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(SnackBar(content: Text('$text 기능 구현 예정')));
            }
          },
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Stack(
              children: [
                Positioned(
                  left: 0,
                  top: 0,
                  bottom: 0,
                  child: Center(
                    child: Image.asset(
                      iconPath,
                      width: 24,
                      height: 24,
                      color:
                          isPhone || text.contains('네이버') ? Colors.white : null,
                    ),
                  ),
                ),
                Center(
                  child: Text(
                    text,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      height: 22 / 16,
                      letterSpacing: -0.0025,
                      color: textColor,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
