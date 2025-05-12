import 'package:babhankki_app/components/responsive_button.dart';
import 'package:babhankki_app/core/constants/api_constants.dart';
import 'package:babhankki_app/screens/home/components/animation_button.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:babhankki_app/services/matching/dto/matching_response.dart';
import 'package:babhankki_app/services/matching/matching_service.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:easy_localization/easy_localization.dart';

class NearMatchingWidget extends ConsumerStatefulWidget {
  const NearMatchingWidget({super.key});

  @override
  ConsumerState<NearMatchingWidget> createState() => _NearMatchingWidgetState();
}

class _NearMatchingWidgetState extends ConsumerState<NearMatchingWidget> {
  Matching? _nearMatching;

  @override
  void initState() {
    super.initState();

    _fetchNearMatching();
  }

  Future<void> _fetchNearMatching() async {
    final matchingService = ref.read(matchingServiceProvider);
    try {
      final response = await matchingService.getNearMatching();
      if (response != null) {
        setState(() {
          _nearMatching = response.matching;
          print('🔄 가까운 매칭 : ${_nearMatching!}');
        });
      }
    } catch (e) {
      // 가까운 매칭 없을 경우
      print('🔄 가까운 매칭 조회 실패 : $e');
    }
  }

  Future<void> _onCancelPressed() async {
    final matchingService = ref.read(matchingServiceProvider);
    try {
      await matchingService.cancelMatching(_nearMatching!.id);

      // 성공 메시지
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('매칭 취소가 완료되었습니다.'),
          backgroundColor: Colors.grey,
          duration: Duration(seconds: 2),
        ),
      );

      // 목록 새로고침
      _nearMatching = null;
    } catch (e) {
      print('🔄 매칭 취소 오류 ${_nearMatching!.id} : $e');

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

  Future<void> _onChatPressed() async {
    context.go('/room/${_nearMatching!.roomId}');
  }

  String _getDate(DateTime dateTime) {
    return DateFormat('yyyy-MM-dd').format(dateTime);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'home.thisWeek.title'.tr(),
            style: TextStyle(
              color: Color(0xFF262627),
              fontSize: 20,
              fontWeight: FontWeight.w400,
              letterSpacing: -0.005,
            ),
          ),
          SizedBox(height: 20),
          if (_nearMatching == null) ...[
            Container(
              width: double.infinity,
              // height: 250,
              padding: EdgeInsets.symmetric(horizontal: 30, vertical: 20),
              decoration: BoxDecoration(
                // color: Color(0xFFF5F5F5),
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: Color(0xFFE0E0E0)),
              ),
              child: Center(
                child: Text(
                  'home.thisWeek.noMatching'.tr(),
                  style: TextStyle(
                    color: Color(0xFF262627),
                    fontSize: 16,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ),
            ),
            // Expanded(
            SizedBox(height: 20),
            ResponsiveButton(
                text: '모임 신청',
                onPressed: () {
                  context.go('/matching');
                },
                backgroundColor: Theme.of(context).primaryColor,
                height: 56,
                textColor: Colors.white)
          ] else ...[
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: _nearMatching != null
                  ? Image.network(
                      ApiConstants.getImageUrl(
                          _nearMatching!.restaurant!.imageKey),
                      fit: BoxFit.fitWidth,
                      width: double.infinity,
                      height: 250,
                    )
                  : Image.asset(
                      'assets/images/restaurant.png',
                      fit: BoxFit.cover,
                      width: double.infinity,
                      height: 250,
                    ),
            ),
            SizedBox(height: 10),
            Row(
              children: [
                Text(
                  _nearMatching != null
                      ? _nearMatching!.restaurant!.name
                      : 'home.thisWeek.restaurant'.tr(),
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    letterSpacing: -0.0025,
                  ),
                ),
                SizedBox(width: 10),
                Text(
                  'home.thisWeek.category'.tr(),
                  style: TextStyle(
                    color: Color(0xFF757575),
                    fontSize: 12,
                    fontWeight: FontWeight.w400,
                    letterSpacing: -0.0025,
                  ),
                ),
                Spacer(),
                Text(
                  _nearMatching != null
                      ? DateFormat('yyyy-MM-dd').format(_nearMatching!.targetDt)
                      : 'home.thisWeek.time'.tr(args: ['4/12', '목', '20']),
                  style: TextStyle(
                    color: Color(0xFFE67624),
                    fontSize: 12,
                    fontWeight: FontWeight.w400,
                    letterSpacing: -0.0025,
                  ),
                ),
              ],
            ),
            SizedBox(height: 32),
            // 버튼
            _nearMatching?.roomId == null
                ? ResponsiveButton(
                    text: '모임 취소',
                    onPressed: () {
                      _onCancelPressed();
                    },
                    backgroundColor: Theme.of(context).primaryColor,
                    height: 56,
                    textColor: Colors.white)
                // animation button
                : AnimationButton(
                    text: 'home.thisWeek.chatButton'.tr(),
                    // 컨텐츠룸 페이지로 이동
                    onPressed: () {
                      _onChatPressed();
                    },
                    backgroundColor: Color(0xFF262627),
                    textColor: Colors.white)
          ],
        ],
      ),
    );
  }
}
