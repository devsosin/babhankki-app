import 'package:flutter/material.dart';
import '../screens/home_screen.dart';
import '../screens/meeting_screen.dart';
import '../screens/matching_screen.dart';
import '../screens/mypage_screen.dart';
import 'dart:developer' as developer;

class CustomBottomBar extends StatelessWidget {
  final int currentIndex;
  final Function(int) onTap;

  const CustomBottomBar({
    Key? key,
    required this.currentIndex,
    required this.onTap,
  }) : super(key: key);

  void _handleNavigation(BuildContext context, int index) {
    if (index == currentIndex) return;

    developer.log('CustomBottomBar - Navigating to index: $index');

    switch (index) {
      case 0:
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => HomeScreen()),
        );
        break;
      case 1:
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => MeetingScreen()),
        );
        break;
      case 2:
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => MatchingScreen()),
        );
        break;
      case 3:
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => MypageScreen()),
        );
        break;
    }

    onTap(index);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.fromLTRB(16, 8, 16, 20),
      height: 98,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _buildTabButton(
            context: context,
            index: 0,
            isSelected: currentIndex == 0,
            child: _buildIcon(
              'assets/icons/disable_home_icon.png',
              'assets/icons/able_home_icon.png',
              isSelected: currentIndex == 0,
            ),
          ),
          _buildTabButton(
            context: context,
            index: 1,
            isSelected: currentIndex == 1,
            child: _buildIcon(
              'assets/icons/disable_meeting_icon.png',
              'assets/icons/able_meeting_icon.png',
              isSelected: currentIndex == 1,
            ),
          ),
          _buildTabButton(
            context: context,
            index: 2,
            isSelected: currentIndex == 2,
            child: _buildIcon(
              'assets/icons/disable_matching_icon.png',
              'assets/icons/able_matching_icon.png',
              isSelected: currentIndex == 2,
            ),
          ),
          _buildTabButton(
            context: context,
            index: 3,
            isSelected: currentIndex == 3,
            child: _buildIcon(
              'assets/icons/disable_mypage_icon.png',
              'assets/icons/able_mypage_icon.png',
              isSelected: currentIndex == 3,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTabButton({
    required BuildContext context,
    required int index,
    required bool isSelected,
    required Widget child,
  }) {
    return SizedBox(
      width: 48,
      height: 40,
      child: MaterialButton(
        padding: EdgeInsets.zero,
        onPressed: () => _handleNavigation(context, index),
        child: child,
      ),
    );
  }

  Widget _buildIcon(
    String defaultIcon,
    String selectedIcon, {
    required bool isSelected,
  }) {
    return SizedBox(
      width: 28,
      height: 27,
      child: Image.asset(
        isSelected ? selectedIcon : defaultIcon,
        width: 28,
        height: 27,
      ),
    );
  }
}
