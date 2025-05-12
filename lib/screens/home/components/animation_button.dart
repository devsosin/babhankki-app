// Border Circular Animation Button
import 'package:flutter/material.dart';
import 'dart:math' as math;

class AnimationButton extends StatefulWidget {
  final String text;
  final VoidCallback onPressed;
  final Color backgroundColor;
  final Color textColor;

  const AnimationButton({
    super.key,
    required this.text,
    required this.onPressed,
    required this.backgroundColor,
    required this.textColor,
  });

  @override
  State<AnimationButton> createState() => _AnimationButtonState();
}

class _AnimationButtonState extends State<AnimationButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    )..repeat(reverse: false);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final List<Color> gradientColors = [
      const Color(0xFFF84FE3),
      const Color(0xFF4C74C4),
      const Color(0xFF21AFC9),
      const Color(0xFF00F0D6),
      const Color(0xFFA5B32C),
      const Color(0xFF99CC35),
      const Color(0xFFFDCC00),
    ];

    final List<double> gradientStops = [
      0.0,
      0.12,
      0.25,
      0.37,
      0.75,
      0.90,
      1.0,
    ];

    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return GestureDetector(
          onTap: widget.onPressed,
          child: Container(
            width: double.infinity,
            height: 56,
            decoration: BoxDecoration(
              border: Border.all(width: 3.0, color: Colors.transparent),
              borderRadius: BorderRadius.circular(16),
              gradient: SweepGradient(
                colors: gradientColors,
                stops: gradientStops,
                transform: GradientRotation(_controller.value * 2 * math.pi),
                tileMode: TileMode.clamp,
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.all(2.0),
              child: Container(
                decoration: BoxDecoration(
                  color: widget.backgroundColor,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Text(
                        // 다음날 00시까지 현재부터 남은 시간:분:초 계산
                        _getRemainingTime(),
                        style: Theme.of(context)
                            .textTheme
                            .bodyMedium
                            ?.copyWith(color: widget.textColor),
                        textAlign: TextAlign.center,
                      ),
                      Expanded(
                        child: Text(
                          widget.text,
                          style: Theme.of(context)
                              .textTheme
                              .headlineSmall
                              ?.copyWith(color: widget.textColor),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  String _getRemainingTime() {
    final now = DateTime.now();
    final tomorrow = DateTime(now.year, now.month, now.day + 1);
    final difference = tomorrow.difference(now);

    final hours = difference.inHours;
    final minutes = difference.inMinutes % 60;
    final seconds = difference.inSeconds % 60;

    if (hours < 1) {
      return '${minutes.toString()}:${seconds.toString().padLeft(2, '0')}';
    }
    return '${hours.toString()}:${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';
  }
}
