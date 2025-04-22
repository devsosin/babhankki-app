import 'package:flutter/material.dart';

class RegionCard extends StatelessWidget {
  final String region;
  final bool isSelected;
  final Function(String) onTap;
  const RegionCard(
      {super.key,
      required this.region,
      required this.isSelected,
      required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        onTap(region);
      },
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        margin: EdgeInsets.only(bottom: 12),
        decoration: BoxDecoration(
          color: isSelected ? Color(0xFFFFF4E6) : Colors.white,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: isSelected ? Color(0xFFE67624) : Color(0xFFE0E0E0),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(region,
                style: TextStyle(
                  fontFamily: 'Pretendard',
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                )),
            Container(
              width: 24,
              height: 24,
              decoration: BoxDecoration(
                color: isSelected ? Color(0xFFFFD39B) : Colors.white,
                borderRadius: BorderRadius.circular(5),
                border: Border.all(
                  color: isSelected ? Color(0xFFE67624) : Color(0xFFE0E0E0),
                ),
              ),
              child: isSelected
                  ? Icon(
                      Icons.check,
                      color: Color(0xFFE67624),
                      size: 20,
                    )
                  : Container(),
            ),
          ],
        ),
      ),
    );
  }
}
