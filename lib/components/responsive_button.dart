import 'package:flutter/material.dart';
import 'package:babhankki_app/core/utils/responsive_utils.dart';

class ResponsiveButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final Color backgroundColor;
  final Color? borderColor;
  final Color textColor;
  final double? width;
  final double? height;
  final double baseFontSize;
  final double basePadding;
  final Widget? icon;
  final double baseIconSize;

  const ResponsiveButton({
    Key? key,
    required this.text,
    required this.onPressed,
    required this.backgroundColor,
    this.borderColor = Colors.transparent,
    required this.textColor,
    this.width,
    this.height,
    this.baseFontSize = 16,
    this.basePadding = 16,
    this.icon,
    this.baseIconSize = 24,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final double adaptiveFontSize =
        ResponsiveUtils.getAdaptiveFontSize(context, baseFontSize);
    final double adaptivePadding =
        ResponsiveUtils.getAdaptivePadding(context, basePadding);
    final double adaptiveIconSize =
        ResponsiveUtils.getAdaptiveIconSize(context, baseIconSize);

    double buttonWidth = width ?? ResponsiveUtils.getScreenWidth(context);
    if (ResponsiveUtils.isTablet(context)) {
      buttonWidth *= 0.7;
    } else if (ResponsiveUtils.isDesktop(context)) {
      buttonWidth *= 0.5;
    }

    return SizedBox(
      width: buttonWidth,
      height: height,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: backgroundColor,
          padding: EdgeInsets.symmetric(
            horizontal: adaptivePadding,
            vertical: adaptivePadding / 2,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
            side: BorderSide(color: borderColor ?? Colors.transparent),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (icon != null) ...[
              SizedBox(
                width: adaptiveIconSize,
                height: adaptiveIconSize,
                child: icon,
              ),
              SizedBox(width: adaptivePadding / 2),
            ],
            Expanded(
              child: Text(
                text,
                style: TextStyle(
                  color: textColor,
                  fontSize: adaptiveFontSize,
                  fontWeight: FontWeight.w600,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                textAlign: TextAlign.center,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
