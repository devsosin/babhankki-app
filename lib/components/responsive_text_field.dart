import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:babhankki_app/core/utils/responsive_utils.dart';

class ResponsiveTextField extends StatelessWidget {
  final String? label;
  final String? hint;
  final TextEditingController? controller;
  final String? Function(String?)? validator;
  final TextInputType? keyboardType;
  final bool obscureText;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final int? maxLines;
  final int? minLines;
  final List<TextInputFormatter>? inputFormatters;
  final void Function(String)? onChanged;
  final void Function(String)? onSubmitted;
  final FocusNode? focusNode;
  final double baseFontSize;
  final double basePadding;
  final double? width;
  final double? height;

  const ResponsiveTextField({
    Key? key,
    this.label,
    this.hint,
    this.controller,
    this.validator,
    this.keyboardType,
    this.obscureText = false,
    this.prefixIcon,
    this.suffixIcon,
    this.maxLines = 1,
    this.minLines,
    this.inputFormatters,
    this.onChanged,
    this.onSubmitted,
    this.focusNode,
    this.baseFontSize = 16.0,
    this.basePadding = 16.0,
    this.width,
    this.height,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final fontSize = ResponsiveUtils.getAdaptiveFontSize(context, baseFontSize);
    final padding = ResponsiveUtils.getAdaptivePadding(context, basePadding);
    final screenWidth = ResponsiveUtils.getScreenWidth(context);

    // 텍스트 필드 너비 계산
    double fieldWidth = width ?? screenWidth * 0.9;
    if (ResponsiveUtils.isTablet(context)) {
      fieldWidth = width ?? screenWidth * 0.7;
    } else if (ResponsiveUtils.isDesktop(context)) {
      fieldWidth = width ?? screenWidth * 0.5;
    }

    return SizedBox(
      width: fieldWidth,
      height: height,
      child: TextFormField(
        controller: controller,
        validator: validator,
        keyboardType: keyboardType,
        obscureText: obscureText,
        maxLines: maxLines,
        minLines: minLines,
        inputFormatters: inputFormatters,
        onChanged: onChanged,
        onFieldSubmitted: onSubmitted,
        focusNode: focusNode,
        style: TextStyle(
          fontSize: fontSize,
          color: Theme.of(context).textTheme.bodyLarge?.color,
        ),
        decoration: InputDecoration(
          labelText: label,
          hintText: hint,
          prefixIcon: prefixIcon,
          suffixIcon: suffixIcon,
          contentPadding: EdgeInsets.all(padding),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8.0),
          ),
          labelStyle: TextStyle(
            fontSize: fontSize * 0.9,
            color: Theme.of(context).hintColor,
          ),
          hintStyle: TextStyle(
            fontSize: fontSize * 0.9,
            color: Theme.of(context).hintColor,
          ),
        ),
      ),
    );
  }
}
