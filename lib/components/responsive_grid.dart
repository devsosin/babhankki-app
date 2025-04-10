import 'package:flutter/material.dart';
import 'package:babhankki_app/core/utils/responsive_utils.dart';

class ResponsiveGrid extends StatelessWidget {
  final List<Widget> children;
  final double spacing;
  final double runSpacing;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;
  final double baseSpacing;

  const ResponsiveGrid({
    Key? key,
    required this.children,
    this.spacing = 16.0,
    this.runSpacing = 16.0,
    this.padding,
    this.margin,
    this.baseSpacing = 16.0,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final adaptiveSpacing =
        ResponsiveUtils.getAdaptivePadding(context, baseSpacing);

    // 화면 크기에 따른 그리드 열 수 결정
    int crossAxisCount = 1;
    if (ResponsiveUtils.isTablet(context)) {
      crossAxisCount = 2;
    } else if (ResponsiveUtils.isDesktop(context)) {
      crossAxisCount = 3;
    }

    return Padding(
      padding: padding ?? EdgeInsets.all(adaptiveSpacing),
      child: GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: crossAxisCount,
          crossAxisSpacing: spacing,
          mainAxisSpacing: runSpacing,
          childAspectRatio: 1.0,
        ),
        itemCount: children.length,
        itemBuilder: (context, index) => children[index],
      ),
    );
  }
}
