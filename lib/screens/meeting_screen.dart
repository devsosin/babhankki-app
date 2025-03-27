import 'package:flutter/material.dart';
import '../components/custom_bottom_bar.dart';
import '../components/custom_calendar.dart';
import 'dart:developer' as developer;

class MeetingScreen extends StatefulWidget {
  @override
  State<MeetingScreen> createState() => _MeetingScreenState();
}

class _MeetingScreenState extends State<MeetingScreen> {
  int _currentIndex = 1; // 미팅 탭이 선택된 상태
  DateTime _focusedDay = DateTime.now();
  DateTime? _selectedDay;

  // 예약된 날짜들 (파란점, 초록점으로 표시될 날짜들)
  final Set<DateTime> _blueDotDays = {
    DateTime(2024, 4, 5),
  };

  final Set<DateTime> _greenDotDays = {
    DateTime(2024, 4, 12),
  };

  @override
  void initState() {
    super.initState();
    developer.log('MeetingScreen - Current Index: $_currentIndex');
  }

  void _onDaySelected(DateTime selectedDay, DateTime focusedDay) {
    setState(() {
      _selectedDay = selectedDay;
      _focusedDay = focusedDay;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            CustomCalendar(
              focusedDay: _focusedDay,
              selectedDay: _selectedDay,
              onDaySelected: _onDaySelected,
              blueDotDays: _blueDotDays,
              greenDotDays: _greenDotDays,
            ),
            if (_selectedDay == null) ...[
              Expanded(
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        '예정된 식사 약속이 없어요!',
                        style: TextStyle(
                          fontFamily: 'Pretendard',
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFF262627),
                        ),
                      ),
                      SizedBox(height: 8),
                      Text(
                        '새로운 분들과 따뜻한 한 끼 함께하시겠어요? 😊',
                        style: TextStyle(
                          fontFamily: 'Pretendard',
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                          color: Color(0xFF757575),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
            Padding(
              padding: EdgeInsets.all(20),
              child: ElevatedButton(
                onPressed: () {
                  // TODO: 모임 신청 로직 구현
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xFFE67624),
                  minimumSize: Size(double.infinity, 58),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                child: Text(
                  '모임 신청',
                  style: TextStyle(
                    fontFamily: 'Pretendard',
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                    letterSpacing: -0.0025,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.3),
              blurRadius: 1,
              offset: Offset(0, -1),
            ),
          ],
        ),
        child: CustomBottomBar(
          currentIndex: _currentIndex,
          onTap: (index) {
            setState(() {
              _currentIndex = index;
              developer.log(
                  'MeetingScreen - Current Index changed to: $_currentIndex');
            });
          },
        ),
      ),
    );
  }
}
