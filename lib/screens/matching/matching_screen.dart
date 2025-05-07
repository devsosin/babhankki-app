import 'package:babhankki_app/core/constants/api_constants.dart';
import 'package:babhankki_app/services/matching/dto/matching_response.dart';
import 'package:babhankki_app/services/matching/matching_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../components/responsive_button.dart';
import '../../components/custom_bottom_bar.dart';

class MatchingScreen extends ConsumerStatefulWidget {
  @override
  ConsumerState<MatchingScreen> createState() => _MatchingScreenState();
}

class _MatchingScreenState extends ConsumerState<MatchingScreen> {
  int _currentIndex = 2; // 매칭 탭이 선택된 상태
  bool _showDialog = false;
  int selectedMatchingId = 0;
  List<Matching> _matchings = [];

  @override
  void initState() {
    super.initState();
    _fetchMatchings();
  }

  void _onApplyPressed(int id) {
    setState(() {
      _showDialog = true;
      selectedMatchingId = id;
    });
  }

  Future<void> _fetchMatchings() async {
    try {
      final matchingService = ref.read(matchingServiceProvider);
      final matchingResponse = await matchingService.getMatchings();

      print('🔄 매칭 응답 처리: ${matchingResponse?.data.matchings.length ?? 0}개 항목');

      if (mounted) {
        setState(() {
          _matchings = matchingResponse?.data.matchings ?? [];
        });
      }
    } catch (e) {
      print('🔄 매칭 화면 데이터 조회 오류: $e');

      if (mounted) {
        setState(() {
          _matchings = [];
        });

        // 옵션: 사용자에게 오류 알림
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('매칭 정보를 불러오는데 실패했습니다.'),
            duration: Duration(seconds: 3),
          ),
        );
      }
    }
  }

  Future<void> _applyMatching() async {
    final matchingService = ref.read(matchingServiceProvider);
    try {
      await matchingService.applyMatching(selectedMatchingId);
    } catch (e) {
      // 토스트 메시지 띄우기
      print('🔄 매칭 신청 오류 : $e');
      return;
    }

    setState(() {
      _matchings = _matchings
          .map((matching) => matching.id == selectedMatchingId
              ? matching.copyWith(isParticipated: true)
              : matching)
          .toList();
    });
  }

  Widget _buildApplyButton(int id) {
    return ResponsiveButton(
      text: '신청하기',
      onPressed: () => _onApplyPressed(id),
      backgroundColor: Color(0xFFE67624),
      textColor: Colors.white,
      baseFontSize: 14,
      basePadding: 10,
    );
  }

  Widget _buildCancelButton(int id) {
    return ResponsiveButton(
      text: '취소하기',
      onPressed: () => _onCancelPressed(id),
      backgroundColor: Color(0xFFE67624),
      textColor: Colors.white,
      baseFontSize: 14,
      basePadding: 10,
    );
  }

  Future<void> _onCancelPressed(int id) async {
    final matchingService = ref.read(matchingServiceProvider);
    try {
      await matchingService.cancelMatching(id);
    } catch (e) {
      print('🔄 매칭 취소 오류 $id : $e');
      return;
    }
    setState(() {
      _matchings = _matchings
          .map((matching) => matching.id == id
              ? matching.copyWith(isParticipated: false)
              : matching)
          .toList();
    });
  }

  Widget _buildShareButton() {
    return ResponsiveButton(
      text: '공유',
      onPressed: () {},
      backgroundColor: Color(0xFFE67624),
      textColor: Colors.white,
      baseFontSize: 14,
      basePadding: 10,
    );
  }

  Widget _buildDialogButton(String text, VoidCallback onPressed) {
    return ResponsiveButton(
      text: text,
      onPressed: onPressed,
      backgroundColor: text == '확인' ? Color(0xFFE67624) : Colors.white,
      textColor: text == '확인' ? Colors.white : Color(0xFF757575),
      baseFontSize: 16,
      basePadding: 16,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          SafeArea(
            child: Column(
              children: [
                // 상단 필터링 영역
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Container(
                            padding: EdgeInsets.symmetric(
                                horizontal: 22, vertical: 8),
                            decoration: BoxDecoration(
                              border: Border.all(color: Color(0xFFE0E0E0)),
                              borderRadius: BorderRadius.circular(160),
                            ),
                            child: Text(
                              '날짜',
                              style: TextStyle(
                                fontFamily: 'Pretendard',
                                fontSize: 14,
                                fontWeight: FontWeight.w400,
                                color: Color(0xFF262627),
                              ),
                            ),
                          ),
                          SizedBox(width: 16),
                          Container(
                            padding: EdgeInsets.symmetric(
                                horizontal: 22, vertical: 8),
                            decoration: BoxDecoration(
                              border: Border.all(color: Color(0xFFE0E0E0)),
                              borderRadius: BorderRadius.circular(160),
                            ),
                            child: Text(
                              '지역',
                              style: TextStyle(
                                fontFamily: 'Pretendard',
                                fontSize: 14,
                                fontWeight: FontWeight.w400,
                                color: Color(0xFF262627),
                              ),
                            ),
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          Text(
                            '인기순',
                            style: TextStyle(
                              fontFamily: 'Pretendard',
                              fontSize: 14,
                              fontWeight: FontWeight.w400,
                              color: Color(0xFF262627),
                            ),
                          ),
                          Icon(Icons.keyboard_arrow_down),
                        ],
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 20),
                // 매칭 리스트
                Expanded(
                  child: _matchings.isEmpty
                      ? _buildEmptyState()
                      : ListView.separated(
                          padding: EdgeInsets.symmetric(horizontal: 20),
                          itemCount: _matchings.length,
                          separatorBuilder: (context, index) => Container(
                            height: 3,
                            color: Color(0xFFF5F4F5),
                          ),
                          itemBuilder: (context, index) {
                            final matching = _matchings[index];
                            return Container(
                              height: 150,
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Container(
                                    width: 120,
                                    height: 120,
                                    decoration: BoxDecoration(
                                      color: index % 2 == 0
                                          ? Colors.blue
                                          : Colors.red,
                                      borderRadius: BorderRadius.circular(5),
                                    ),
                                    child: Center(
                                      child: Image.network(
                                        '${ApiConstants.cloudFrontUrl}${ApiConstants.imagePath}/raw/${matching.restaurant?.imageKey}',
                                        fit: BoxFit.cover,
                                      ),
                                    ),
                                  ),
                                  SizedBox(width: 23),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Container(
                                          padding: EdgeInsets.symmetric(
                                              horizontal: 10, vertical: 3),
                                          decoration: BoxDecoration(
                                            color: Color(0xFFFDEDEE),
                                            borderRadius:
                                                BorderRadius.circular(30),
                                          ),
                                          child: Text(
                                            '16명중 13명이 만족한',
                                            style: TextStyle(
                                              fontFamily: 'Pretendard',
                                              fontSize: 12,
                                              fontWeight: FontWeight.w600,
                                              color: Color(0xFFF33838),
                                            ),
                                          ),
                                        ),
                                        SizedBox(height: 10),
                                        Text(
                                          '강남구 저녁식사모임',
                                          style: TextStyle(
                                            fontFamily: 'Pretendard',
                                            fontSize: 16,
                                            fontWeight: FontWeight.w700,
                                            color: Color(0xFF222B45),
                                          ),
                                        ),
                                        Text(
                                          '${matching.targetDt.year}.${matching.targetDt.month}.${matching.targetDt.day} 목 19:00',
                                          style: TextStyle(
                                            fontFamily: 'Pretendard',
                                            fontSize: 14,
                                            fontWeight: FontWeight.w400,
                                            color: Color(0xFF9E9E9E),
                                          ),
                                        ),
                                        SizedBox(height: 10),
                                        Row(
                                          children: [
                                            Icon(Icons.people_outline,
                                                size: 16,
                                                color: Color(0xFF9E9E9E)),
                                            SizedBox(width: 7),
                                            Text(
                                              // 전체 참여자 수 연동 필요
                                              '${0}/6',
                                              style: TextStyle(
                                                fontFamily: 'Pretendard',
                                                fontSize: 14,
                                                fontWeight: FontWeight.w400,
                                                color: Color(0xFF9E9E9E),
                                              ),
                                            ),
                                          ],
                                        ),
                                        Spacer(),
                                        SizedBox(
                                          width: double.infinity,
                                          child: Row(
                                            children: [
                                              Expanded(
                                                flex: 7,
                                                child: matching.isParticipated!
                                                    ? _buildCancelButton(
                                                        matching.id)
                                                    : _buildApplyButton(
                                                        matching.id),
                                              ),
                                              SizedBox(width: 7),
                                              Expanded(
                                                flex: 3,
                                                child: _buildShareButton(),
                                              ),
                                            ],
                                          ),
                                        ),
                                        SizedBox(height: 15),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            );
                          },
                        ),
                ),
              ],
            ),
          ),
          if (_showDialog)
            GestureDetector(
              onTap: () {
                setState(() {
                  _showDialog = false;
                });
              },
              child: Container(
                color: Colors.black.withOpacity(0.5),
                child: Center(
                  child: Container(
                    width: 350,
                    height: 180,
                    padding: EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          '신청하시겠어요?',
                          style: TextStyle(
                            fontFamily: 'Pretendard',
                            fontSize: 20,
                            fontWeight: FontWeight.w700,
                            color: Color(0xFF262627),
                          ),
                        ),
                        SizedBox(height: 10),
                        Text(
                          '취소는 모임 전날까지만 가능합니다.',
                          style: TextStyle(
                            fontFamily: 'Pretendard',
                            fontSize: 14,
                            fontWeight: FontWeight.w400,
                            color: Color(0xFF757575),
                          ),
                        ),
                        SizedBox(height: 20),
                        Row(
                          children: [
                            Expanded(
                              child: _buildDialogButton('취소', () {
                                setState(() {
                                  _showDialog = false;
                                  selectedMatchingId = 0;
                                });
                              }),
                            ),
                            SizedBox(width: 10),
                            Expanded(
                              child: _buildDialogButton('확인', () {
                                if (selectedMatchingId == 0) {
                                  // 에러..? 원래 나오면안됨
                                  print('🔄 매칭 신청 id가 0입니다.');
                                  return;
                                }
                                print('🔄 매칭 신청 id : $selectedMatchingId');
                                _applyMatching();

                                setState(() {
                                  _showDialog = false;
                                });
                              }),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
        ],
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

  // 빈 상태 위젯 추가
  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.calendar_today_outlined,
            size: 48,
            color: Color(0xFFE0E0E0),
          ),
          SizedBox(height: 16),
          Text(
            '조회 가능한 매칭이 없습니다',
            style: TextStyle(
              fontFamily: 'Pretendard',
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: Color(0xFF757575),
            ),
          ),
          SizedBox(height: 8),
          Text(
            '새로운 매칭이 생기면 알려드릴게요',
            style: TextStyle(
              fontFamily: 'Pretendard',
              fontSize: 14,
              fontWeight: FontWeight.w400,
              color: Color(0xFF9E9E9E),
            ),
          ),
        ],
      ),
    );
  }
}
