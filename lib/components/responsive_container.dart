import 'package:flutter/material.dart';
import 'package:babhankki_app/core/utils/responsive_utils.dart';

class ResponsiveContainer extends StatelessWidget {
  final Widget child;
  final Color? color;
  final double? width;
  final double? height;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;
  final BoxDecoration? decoration;
  final double basePadding;
  final AlignmentGeometry? alignment;

  const ResponsiveContainer({
    Key? key,
    required this.child,
    this.color,
    this.width,
    this.height,
    this.padding,
    this.margin,
    this.decoration,
    this.basePadding = 16.0,
    this.alignment,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final screenWidth = ResponsiveUtils.getScreenWidth(context);
    final adaptivePadding =
        ResponsiveUtils.getAdaptivePadding(context, basePadding);

    // 컨테이너 너비 계산
    double containerWidth = width ?? screenWidth * 0.9;
    if (ResponsiveUtils.isTablet(context)) {
      containerWidth = width ?? screenWidth * 0.7;
    } else if (ResponsiveUtils.isDesktop(context)) {
      containerWidth = width ?? screenWidth * 0.5;
    }

    return Container(
      width: containerWidth,
      height: height,
      padding: padding ?? EdgeInsets.all(adaptivePadding),
      margin: margin,
      decoration: decoration ??
          BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(8.0),
          ),
      alignment: alignment,
      child: child,
    );
  }
}
