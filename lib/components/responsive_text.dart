import 'package:flutter/material.dart';
import 'package:babhankki_app/core/utils/responsive_utils.dart';

class ResponsiveText extends StatelessWidget {
  final String text;
  final TextStyle? style;
  final TextAlign? textAlign;
  final double baseFontSize;
  final FontWeight? fontWeight;
  final Color? color;
  final int? maxLines;
  final TextOverflow? overflow;

  const ResponsiveText({
    Key? key,
    required this.text,
    this.style,
    this.textAlign,
    this.baseFontSize = 16.0,
    this.fontWeight,
    this.color,
    this.maxLines,
    this.overflow,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final fontSize = ResponsiveUtils.getAdaptiveFontSize(context, baseFontSize);

    return Text(
      text,
      style: style ??
          TextStyle(
            fontSize: fontSize,
            fontWeight: fontWeight ?? FontWeight.normal,
            color: color ?? Theme.of(context).textTheme.bodyLarge?.color,
          ),
      textAlign: textAlign,
      maxLines: maxLines,
      overflow: overflow,
    );
  }
}
