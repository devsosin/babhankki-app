import 'package:babhankki_app/services/matching/dto/matching_response.dart';
import 'package:babhankki_app/services/matching/matching_service.dart';
import 'package:flutter/material.dart';
import '../components/responsive_button.dart';
import '../components/custom_bottom_bar.dart';
import '../components/custom_calendar.dart';
import 'dart:developer' as developer;
import 'package:flutter_riverpod/flutter_riverpod.dart';

class MeetingScreen extends ConsumerStatefulWidget {
  @override
  ConsumerState<MeetingScreen> createState() => _MeetingScreenState();
}

class _MeetingScreenState extends ConsumerState<MeetingScreen> {
  int _currentIndex = 1; // 미팅 탭이 선택된 상태
  DateTime _focusedDay = DateTime.now();
  DateTime? _selectedDay;
  List<Matching> _matchings = [];

  // 예약된 날짜들 (파란점, 초록점으로 표시될 날짜들) - state에 따라 지난, 진행 예정 표시
  Set<DateTime> _blueDotDays = {};
  Set<DateTime> _greenDotDays = {};

  Matching? _selectedMatching;

  @override
  void initState() {
    super.initState();
    developer.log('MeetingScreen - Current Index: $_currentIndex');
    DateTime now = DateTime.now();
    _onMonthChanged(now.year, now.month).then((_) {
      // 연월일만 가져오기
      _onDaySelected(DateTime(now.year, now.month, now.day),
          DateTime(now.year, now.month, now.day));
    });
  }

  void _onDaySelected(DateTime selectedDay, DateTime focusedDay) {
    setState(() {
      _selectedDay = selectedDay;
      _focusedDay = focusedDay;

      _selectedMatching = _matchings.firstWhere(
        (matching) => compareDate(matching.targetDt, selectedDay),
        orElse: () => Matching(
          id: 0,
          status: '',
          isParticipated: false,
          targetDt: DateTime.now(),
          restaurant: null,
          roomId: null,
          reviewId: null,
          genders: [],
          interests: [],
        ),
      );
    });
  }

  bool compareDate(DateTime date1, DateTime date2) {
    return date1.year == date2.year &&
        date1.month == date2.month &&
        date1.day == date2.day;
  }

  Widget _buildApplyButton() {
    return ResponsiveButton(
      text: '모임 신청',
      onPressed: () {
        // TODO: 모임 신청 로직 구현
        // 모임 신청 페이지로 이동 (날짜 설정)
      },
      backgroundColor: Color(0xFFE67624),
      textColor: Colors.white,
      baseFontSize: 18,
      basePadding: 20,
    );
  }

  Future<void> _onMonthChanged(int year, int month) async {
    print('🔄 월 변경 : $year, $month');
    final matchingService = ref.read(matchingServiceProvider);
    final response = await matchingService.getMatchingsWithYm(year, month);
    print('🔄 매칭 응답 : ${response?.data.matchings}');
    setState(() {
      _matchings = response?.data.matchings ?? [];
      _blueDotDays = _matchings
          .where((matching) => matching.status != 'FINISH')
          .map((matching) => matching.targetDt)
          .toSet();
      _greenDotDays = _matchings
          .where((matching) => matching.status == 'FINISH')
          .map((matching) => matching.targetDt)
          .toSet();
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
              onMonthChanged: _onMonthChanged,
            ),
            if (_selectedMatching == null || _selectedMatching?.id == 0) ...[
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
                      Padding(
                        padding: EdgeInsets.all(20),
                        child: _buildApplyButton(),
                      ),
                    ],
                  ),
                ),
              ),
            ] else if (_selectedMatching?.id != 0) ...[
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  // 모임 상세 정보
                  Expanded(
                    child: Padding(
                      padding: EdgeInsets.all(20.0),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.max,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                '${_selectedMatching?.restaurant?.name}',
                                style: TextStyle(
                                  fontFamily: 'Pretendard',
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              Badge(
                                label: Text(
                                  '${_selectedMatching?.status == "WAIT" ? "확정 전" : "확정"}',
                                  style: Theme.of(context).textTheme.labelSmall,
                                ),
                                padding: EdgeInsets.symmetric(
                                    horizontal: 16, vertical: 5),
                                backgroundColor:
                                    _selectedMatching?.status == "WAIT"
                                        ? Colors.grey
                                        : Theme.of(context)
                                            .colorScheme
                                            .primary
                                            .withAlpha(40),
                                textColor: _selectedMatching?.status == "WAIT"
                                    ? Colors.black
                                    : Theme.of(context).colorScheme.onPrimary,
                              ),
                            ],
                          ),
                          SizedBox(height: 10),
                          Text('19:00 - 23:00'),
                          SizedBox(height: 20),
                          Row(
                            children: [
                              // 지도 확인
                              Expanded(
                                child: ResponsiveButton(
                                  text: '지도 확인',
                                  onPressed: () {},
                                  backgroundColor:
                                      Theme.of(context).primaryColor,
                                  textColor: Colors.white,
                                ),
                              ),
                              SizedBox(width: 10),
                              // 모임 취소
                              // status에 따라 버튼 기능 변경
                              Expanded(
                                child: ResponsiveButton(
                                  text: '모임 취소',
                                  onPressed: () {},
                                  backgroundColor:
                                      Theme.of(context).primaryColor,
                                  textColor: Colors.white,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ],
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
        ),
      ),
    );
  }
}
