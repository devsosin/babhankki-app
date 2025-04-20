import 'package:babhankki_app/components/responsive_button.dart';
import 'package:flutter/material.dart';

class StartPage extends StatelessWidget {
  final Function(int) onPressed;

  StartPage({required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset('assets/images/intro_base_image.png'),
            SizedBox(height: 20),
            Text('어떤 경험을 하셨나요?',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w600,
                  color: Colors.black,
                  decoration: TextDecoration.none,
                )),
            SizedBox(height: 10),
            Text('소중한 의견이 큰 도움이 됩니다.',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w400,
                  color: Colors.black,
                  decoration: TextDecoration.none,
                )),
            SizedBox(height: 20),

            // 버튼 width 180 박스
            Container(
              width: 90,
              child: ResponsiveButton(
                text: '시작',
                onPressed: () {
                  onPressed(1);
                },
                backgroundColor: Theme.of(context).primaryColor,
                textColor: Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
