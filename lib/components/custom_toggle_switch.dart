import 'package:flutter/material.dart';

class CustomToggleSwitch extends StatelessWidget {
  final bool value;
  final Function(bool) onChanged;

  const CustomToggleSwitch({
    Key? key,
    required this.value,
    required this.onChanged,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => onChanged(!value),
      child: AnimatedContainer(
        duration: Duration(milliseconds: 200),
        width: 32,
        height: 16,
        padding: EdgeInsets.all(2),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(40),
          color: value
              ? Color(0xFFFFEEDD) // 활성화 상태 배경색
              : Color.fromRGBO(169, 169, 169, 0.333333), // 비활성화 상태 배경색
        ),
        child: Row(
          mainAxisAlignment:
              value ? MainAxisAlignment.end : MainAxisAlignment.start,
          children: [
            AnimatedContainer(
              duration: Duration(milliseconds: 200),
              width: 12,
              height: 12,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: value
                    ? Color(0xFFE67624) // 활성화 상태 동그라미 색상
                    : Colors.white, // 비활성화 상태 동그라미 색상
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 1,
                    spreadRadius: 0.1,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
