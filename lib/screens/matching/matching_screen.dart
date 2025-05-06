import 'package:babhankki_app/core/constants/api_constants.dart';
import 'package:babhankki_app/services/matching/dto/matching_response.dart';
import 'package:babhankki_app/services/matching/matching_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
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

  // 선택된 필터
  String _selectedRegion = '전체';
  String _selectedSortOption = '인기순';

  // 지역 필터 옵션
  final List<String> _regions = ['전체', '강남', '을지로', '성수', '홍대', '잠실'];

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
          // 변경 불가능한 리스트를 새 리스트로 복사하여 할당
          _matchings =
              List<Matching>.from(matchingResponse?.data.matchings ?? []);

          // 날짜 기준으로 정렬
          if (_matchings.isNotEmpty) {
            _matchings.sort((a, b) => a.targetDt.compareTo(b.targetDt));
          }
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

      setState(() {
        _showDialog = false;
      });

      // 성공 메시지
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('매칭 신청이 완료되었습니다.'),
          backgroundColor: Color(0xFFE67624),
          duration: Duration(seconds: 2),
        ),
      );

      // 목록 새로고침
      _fetchMatchings();
    } catch (e) {
      // 실패 메시지
      print('🔄 매칭 신청 오류 : $e');

      setState(() {
        _showDialog = false;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('매칭 신청에 실패했습니다.'),
          backgroundColor: Colors.red,
          duration: Duration(seconds: 2),
        ),
      );
      return;
    }
  }

  Future<void> _onCancelPressed(int id) async {
    final matchingService = ref.read(matchingServiceProvider);
    try {
      await matchingService.cancelMatching(id);

      // 성공 메시지
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('매칭 취소가 완료되었습니다.'),
          backgroundColor: Colors.grey,
          duration: Duration(seconds: 2),
        ),
      );

      // 목록 새로고침
      _fetchMatchings();
    } catch (e) {
      print('🔄 매칭 취소 오류 $id : $e');

      // 실패 메시지
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('매칭 취소에 실패했습니다.'),
          backgroundColor: Colors.red,
          duration: Duration(seconds: 2),
        ),
      );
      return;
    }
  }

  // 날짜별로 매칭 그룹화
  Map<String, List<Matching>> _groupMatchingsByDate() {
    Map<String, List<Matching>> groupedMatchings = {};

    // 빈 목록인 경우 빈 맵 반환
    if (_matchings.isEmpty) {
      return groupedMatchings;
    }

    for (var matching in _matchings) {
      // 지역 필터 적용 (null 체크 추가)
      if (_selectedRegion != '전체' &&
          (matching.restaurant?.region == null ||
              matching.restaurant?.region != _selectedRegion)) {
        continue;
      }

      try {
        final dateFormat = DateFormat('yyyy-MM-dd');
        final dateKey = dateFormat.format(matching.targetDt);

        if (!groupedMatchings.containsKey(dateKey)) {
          groupedMatchings[dateKey] = [];
        }

        groupedMatchings[dateKey]!.add(matching);
      } catch (e) {
        print('⚠️ 날짜 형식 오류: $e');
        // 오류가 발생한 항목은 건너뜀
        continue;
      }
    }

    return groupedMatchings;
  }

  // 날짜를 사용자 친화적으로 포맷
  String _formatDate(String dateStr) {
    final date = DateTime.parse(dateStr);
    final now = DateTime.now();
    final tomorrow = DateTime(now.year, now.month, now.day + 1);
    final dayAfterTomorrow = DateTime(now.year, now.month, now.day + 2);

    if (date.year == now.year &&
        date.month == now.month &&
        date.day == now.day) {
      return '오늘';
    } else if (date.year == tomorrow.year &&
        date.month == tomorrow.month &&
        date.day == tomorrow.day) {
      return '내일';
    } else if (date.year == dayAfterTomorrow.year &&
        date.month == dayAfterTomorrow.month &&
        date.day == dayAfterTomorrow.day) {
      return '모레';
    } else {
      return DateFormat('M월 d일 (E)', 'ko_KR').format(date);
    }
  }

  @override
  Widget build(BuildContext context) {
    final groupedMatchings = _groupMatchingsByDate();
    final dateKeys = groupedMatchings.keys.toList()..sort();

    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          SafeArea(
            child: Column(
              children: [
                Padding(
                  padding:
                      EdgeInsets.only(left: 20, right: 20, top: 16, bottom: 8),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        '매칭',
                        style: TextStyle(
                          fontFamily: 'Pretendard',
                          fontSize: 20,
                          fontWeight: FontWeight.w600,
                          color: Colors.black,
                        ),
                      ),
                      IconButton(
                        icon: Icon(Icons.refresh),
                        onPressed: _fetchMatchings,
                      ),
                    ],
                  ),
                ),

                // 필터 영역
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  padding: EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                  child: Row(
                    children: [
                      // 지역 필터
                      ..._regions.map((region) => _buildFilterChip(
                            region,
                            _selectedRegion == region,
                            () => setState(() => _selectedRegion = region),
                          )),
                      SizedBox(width: 16),

                      // 정렬 드롭다운
                      Container(
                        padding:
                            EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                        decoration: BoxDecoration(
                          border: Border.all(color: Color(0xFFE0E0E0)),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Row(
                          children: [
                            Text(
                              _selectedSortOption,
                              style: TextStyle(
                                fontFamily: 'Pretendard',
                                fontSize: 14,
                                fontWeight: FontWeight.w400,
                                color: Color(0xFF262627),
                              ),
                            ),
                            Icon(Icons.keyboard_arrow_down, size: 18),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                // 매칭 리스트
                Expanded(
                  child: _matchings.isEmpty
                      ? _buildEmptyState()
                      : ListView.builder(
                          padding: EdgeInsets.symmetric(
                              horizontal: 20, vertical: 10),
                          itemCount: dateKeys.length,
                          itemBuilder: (context, index) {
                            final dateKey = dateKeys[index];
                            final matchingsForDate = groupedMatchings[dateKey]!;

                            return Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                // 날짜 헤더
                                Padding(
                                  padding: EdgeInsets.symmetric(vertical: 16),
                                  child: Text(
                                    _formatDate(dateKey),
                                    style: TextStyle(
                                      fontFamily: 'Pretendard',
                                      fontSize: 18,
                                      fontWeight: FontWeight.w600,
                                      color: Color(0xFF262627),
                                    ),
                                  ),
                                ),

                                // 해당 날짜의 매칭 리스트
                                ...matchingsForDate.map(
                                    (matching) => _buildMatchingCard(matching)),

                                // 구분선
                                if (index < dateKeys.length - 1)
                                  Container(
                                    height: 1,
                                    color: Color(0xFFF5F4F5),
                                    margin: EdgeInsets.symmetric(vertical: 8),
                                  ),
                              ],
                            );
                          },
                        ),
                ),
              ],
            ),
          ),

          // 확인 다이얼로그
          if (_showDialog)
            Container(
              color: Colors.black.withOpacity(0.5),
              child: Center(
                child: Container(
                  width: 300,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  padding: EdgeInsets.all(24),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        '매칭 참여',
                        style: TextStyle(
                          fontFamily: 'Pretendard',
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      SizedBox(height: 16),
                      Text(
                        '이 매칭에 참여하시겠습니까?\n매칭은 무료로 진행됩니다.',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontFamily: 'Pretendard',
                          fontSize: 14,
                          color: Color(0xFF666666),
                        ),
                      ),
                      SizedBox(height: 24),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          Expanded(
                            child: ResponsiveButton(
                              text: '취소',
                              onPressed: () {
                                setState(() {
                                  _showDialog = false;
                                });
                              },
                              backgroundColor: Colors.white,
                              textColor: Color(0xFF666666),
                              baseFontSize: 16,
                              basePadding: 12,
                              borderColor: Color(0xFFE0E0E0),
                            ),
                          ),
                          SizedBox(width: 12),
                          Expanded(
                            child: ResponsiveButton(
                              text: '확인',
                              onPressed: _applyMatching,
                              backgroundColor: Color(0xFFE67624),
                              textColor: Colors.white,
                              baseFontSize: 16,
                              basePadding: 12,
                            ),
                          ),
                        ],
                      ),
                    ],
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

  // 필터 칩 위젯
  Widget _buildFilterChip(String label, bool isSelected, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: EdgeInsets.only(right: 8),
        padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? Color(0xFFFFF4E6) : Colors.white,
          border: Border.all(
            color: isSelected ? Color(0xFFE67624) : Color(0xFFE0E0E0),
          ),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontFamily: 'Pretendard',
            fontSize: 14,
            fontWeight: FontWeight.w400,
            color: isSelected ? Color(0xFFE67624) : Color(0xFF262627),
          ),
        ),
      ),
    );
  }

  // 매칭 카드 위젯
  Widget _buildMatchingCard(Matching matching) {
    final isParticipated = matching.isParticipated ?? false;

    return Container(
      margin: EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Color(0xFFE0E0E0)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 레스토랑 이미지
          ClipRRect(
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(12),
              topRight: Radius.circular(12),
            ),
            child: matching.restaurant?.imageKey != null
                ? Image.network(
                    ApiConstants.getImageUrl(matching.restaurant!.imageKey),
                    width: double.infinity,
                    height: 160,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      print(
                          '⚠️ 이미지 로드 실패: ${matching.restaurant!.imageKey}, 오류: $error');
                      print(
                          '⚠️ 이미지 URL: ${ApiConstants.getImageUrl(matching.restaurant!.imageKey)}');
                      return Container(
                        width: double.infinity,
                        height: 160,
                        color: Colors.grey.shade300,
                        child: Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.restaurant,
                                  size: 48, color: Colors.grey),
                              SizedBox(height: 8),
                              Text(
                                '이미지를 불러올 수 없습니다',
                                style: TextStyle(
                                  fontFamily: 'Pretendard',
                                  fontSize: 12,
                                  color: Colors.grey,
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                    loadingBuilder: (context, child, loadingProgress) {
                      if (loadingProgress == null) return child;
                      return Container(
                        width: double.infinity,
                        height: 160,
                        color: Colors.grey.shade100,
                        child: Center(
                          child: CircularProgressIndicator(
                            value: loadingProgress.expectedTotalBytes != null
                                ? loadingProgress.cumulativeBytesLoaded /
                                    loadingProgress.expectedTotalBytes!
                                : null,
                            valueColor: AlwaysStoppedAnimation<Color>(
                                Color(0xFFE67624)),
                          ),
                        ),
                      );
                    },
                  )
                : Container(
                    width: double.infinity,
                    height: 160,
                    color: Colors.grey.shade300,
                    child: Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.restaurant, size: 48, color: Colors.grey),
                          SizedBox(height: 8),
                          Text(
                            '이미지 정보 없음',
                            style: TextStyle(
                              fontFamily: 'Pretendard',
                              fontSize: 12,
                              color: Colors.grey,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
          ),

          // 레스토랑 정보
          Padding(
            padding: EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // 레스토랑 이름
                Text(
                  matching.restaurant?.name ?? '이름 없음',
                  style: TextStyle(
                    fontFamily: 'Pretendard',
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: Colors.black,
                  ),
                ),
                SizedBox(height: 4),

                // 레스토랑 위치
                Text(
                  '${matching.restaurant?.city ?? ''} ${matching.restaurant?.region ?? ''}',
                  style: TextStyle(
                    fontFamily: 'Pretendard',
                    fontSize: 14,
                    color: Color(0xFF757575),
                  ),
                ),
                SizedBox(height: 12),

                // 날짜 및 시간
                Row(
                  children: [
                    Icon(Icons.calendar_today,
                        size: 16, color: Color(0xFF757575)),
                    SizedBox(width: 4),
                    Text(
                      DateFormat('yyyy년 MM월 dd일').format(matching.targetDt),
                      style: TextStyle(
                        fontFamily: 'Pretendard',
                        fontSize: 14,
                        color: Color(0xFF757575),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 16),

                // 버튼
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: isParticipated
                          ? ResponsiveButton(
                              text: '취소하기',
                              onPressed: () => _onCancelPressed(matching.id),
                              backgroundColor: Colors.white,
                              textColor: Color(0xFFE67624),
                              borderColor: Color(0xFFE67624),
                              baseFontSize: 14,
                              basePadding: 12,
                            )
                          : ResponsiveButton(
                              text: '신청하기',
                              onPressed: () => _onApplyPressed(matching.id),
                              backgroundColor: Color(0xFFE67624),
                              textColor: Colors.white,
                              baseFontSize: 14,
                              basePadding: 12,
                            ),
                    ),
                    SizedBox(width: 12),
                    IconButton(
                      icon: Icon(Icons.share, color: Color(0xFF757575)),
                      onPressed: () {
                        // 공유 기능
                      },
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // 데이터가 없을 때 표시되는 화면
  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.calendar_month,
            size: 64,
            color: Color(0xFFE0E0E0),
          ),
          SizedBox(height: 16),
          Text(
            '현재 진행 중인 매칭이 없습니다',
            style: TextStyle(
              fontFamily: 'Pretendard',
              fontSize: 16,
              color: Color(0xFF757575),
            ),
          ),
          SizedBox(height: 24),
          ResponsiveButton(
            text: '새로고침',
            onPressed: _fetchMatchings,
            backgroundColor: Color(0xFFE67624),
            textColor: Colors.white,
            baseFontSize: 14,
            basePadding: 16,
          ),
        ],
      ),
    );
  }
}
