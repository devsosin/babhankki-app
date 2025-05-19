import 'package:babhankki_app/components/responsive_button.dart';
import 'package:babhankki_app/core/constants/api_constants.dart';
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
            InkWell(
              onTap: () {
                // 컨텐츠룸으로 이동
                final userId = _nearMatching?.id?.toString() ?? '';
                context.go('/content-room?userId=$userId');
              },
              child: Container(
                padding: const EdgeInsets.all(3), // 테두리 두께
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [
                      Colors.red,
                      Colors.orange,
                      Colors.yellow,
                      Colors.green,
                      Colors.blue,
                      Colors.indigo,
                      Colors.purple,
                    ],
                  ),
                  borderRadius: BorderRadius.circular(18), // 안쪽보다 살짝 크게
                ),
                child: Container(
                  width: double.infinity,
                  height: 58,
                  decoration: BoxDecoration(
                    color: const Color(0xFF262627),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Center(
                    child: Text(
                      'home.thisWeek.chatButton'.tr(),
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        letterSpacing: -0.005,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
