import 'package:flutter/material.dart';

enum ButtonSize { large, medium, small }

class CustomButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final bool isEnabled;
  final ButtonSize size;
  final bool isBlack;

  const CustomButton({
    super.key,
    required this.text,
    this.onPressed,
    this.isEnabled = true,
    this.size = ButtonSize.large,
    this.isBlack = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: _getHeight(),
      width: _getWidth(),
      child: TextButton(
        onPressed: isEnabled ? onPressed : null,
        style: TextButton.styleFrom(
          padding: _getPadding(),
          backgroundColor: _getBackgroundColor(),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(_getBorderRadius()),
          ),
        ),
        child: Text(
          text,
          style: TextStyle(
            fontFamily: 'Pretendard',
            fontSize: _getFontSize(),
            fontWeight: _getFontWeight(),
            height: _getLineHeight(),
            letterSpacing: _getLetterSpacing(),
            color: _getTextColor(),
          ),
        ),
      ),
    );
  }

  double _getHeight() {
    switch (size) {
      case ButtonSize.large:
        return 58;
      case ButtonSize.medium:
        return 48;
      case ButtonSize.small:
        return 44;
    }
  }

  double _getWidth() {
    switch (size) {
      case ButtonSize.large:
        return 350;
      case ButtonSize.medium:
        return 280;
      case ButtonSize.small:
        return 90;
    }
  }

  EdgeInsetsGeometry _getPadding() {
    switch (size) {
      case ButtonSize.large:
        return const EdgeInsets.symmetric(horizontal: 24, vertical: 16);
      case ButtonSize.medium:
        return const EdgeInsets.symmetric(horizontal: 16, vertical: 12);
      case ButtonSize.small:
        return const EdgeInsets.symmetric(horizontal: 22, vertical: 4);
    }
  }

  Color _getBackgroundColor() {
    if (!isEnabled) {
      return const Color(0xFFE0E0E0);
    }
    if (isBlack) {
      return const Color(0xFF262627);
    }
    return const Color(0xFFE67624);
  }

  double _getBorderRadius() {
    switch (size) {
      case ButtonSize.large:
        return 16;
      case ButtonSize.medium:
        return 16;
      case ButtonSize.small:
        return 10;
    }
  }

  double _getFontSize() {
    switch (size) {
      case ButtonSize.large:
        return 18;
      case ButtonSize.medium:
        return 16;
      case ButtonSize.small:
        return 14;
    }
  }

  FontWeight _getFontWeight() {
    switch (size) {
      case ButtonSize.large:
        return FontWeight.w600;
      case ButtonSize.medium:
        return FontWeight.w600;
      case ButtonSize.small:
        return FontWeight.w500;
    }
  }

  double _getLineHeight() {
    switch (size) {
      case ButtonSize.large:
        return 1.0;
      case ButtonSize.medium:
        return 1.0;
      case ButtonSize.small:
        return 1.0;
    }
  }

  double _getLetterSpacing() {
    switch (size) {
      case ButtonSize.large:
      case ButtonSize.medium:
        return -0.0025;
      case ButtonSize.small:
        return -0.025;
    }
  }

  Color _getTextColor() {
    if (!isEnabled) {
      return const Color(0xFF9E9E9E);
    }
    return Colors.white;
  }
}
