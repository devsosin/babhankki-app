import 'package:babhankki_app/components/responsive_button.dart';
import 'package:babhankki_app/core/constants/api_constants.dart';
import 'package:babhankki_app/models/profile/profile.dart';
import 'package:babhankki_app/services/profile/dto/profile_response.dart';
import 'package:babhankki_app/services/room/dto/room_response.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:babhankki_app/services/room/room_service.dart';
import 'package:babhankki_app/services/profile/profile_service.dart';
import 'package:go_router/go_router.dart';

class RoomScreen extends ConsumerStatefulWidget {
  final int roomId;

  const RoomScreen({super.key, required this.roomId});

  @override
  ConsumerState<RoomScreen> createState() => _RoomScreenState();
}

class _RoomScreenState extends ConsumerState<RoomScreen> {
  Room? _currentRoom;
  Profile? _myProfile;

  @override
  void initState() {
    super.initState();
    _getRoomInfo();
    _getProfile();
  }

  // room info 조회
  Future<void> _getRoomInfo() async {
    final roomService = ref.read(roomServiceProvider);
    final roomResponse = await roomService.getRoom(widget.roomId);
    print('🔄 방 조회 결과 : $roomResponse');
    setState(() {
      _currentRoom = roomResponse.data;
    });
  }

  // profile 조회
  Future<void> _getProfile() async {
    final profileService = ref.read(profileServiceProvider);
    final profileResponse = await profileService.getProfile();
    print('🔄 프로필 조회 결과 : $profileResponse');
    setState(() {
      _myProfile = profileResponse?.toProfile();
    });
  }

  String _changeContentName(String name) {
    switch (name) {
      case 'selso':
        return 'Appetizer - 자기소개 퀴즈';
      case 'question':
        return 'Main Dish - 오늘의 한끼 주제';
      case 'secret':
        return 'Dessert - 비밀 투표';
    }
    return name;
  }

  @override
  Widget build(BuildContext context) {
    // 컨텐츠 선택 페이지
    return Scaffold(
      appBar: AppBar(
        title: Text(
          '컨텐츠 선택',
          textAlign: TextAlign.center,
        ),
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios, color: Color(0xFF262627)),
          onPressed: () => context.go('/'),
        ),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // circlebox
            Container(
              width: 100,
              height: 100,
              decoration: BoxDecoration(
                // color: Colors.grey,
                shape: BoxShape.circle,
              ),
              child: _myProfile?.imageKey != null &&
                      _myProfile!.imageKey!.isNotEmpty
                  ? Image.network(
                      ApiConstants.getImageUrl(_myProfile!.imageKey!),
                      fit: BoxFit.cover,
                      width: 100,
                    )
                  : Icon(Icons.person, size: 100, color: Colors.grey),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  '${_myProfile?.nickname}님은 ',
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
                Text(
                  '${_currentRoom?.numbers[_myProfile!.userId.toString()]}번',
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                        color: Theme.of(context).colorScheme.primary,
                      ),
                ),
                Text(
                  ' 입니다.',
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              ],
            ),
            SizedBox(
              height: 48.0,
            ),
            ..._currentRoom?.contents.map(
                  (e) => Container(
                    margin: EdgeInsets.only(bottom: 12.0),
                    child: ResponsiveButton(
                      text: _changeContentName(e),
                      onPressed: () {
                        // selso -> 자기소개 퀴즈 없을 시 자기소개 퀴즈 등록 페이지로 이동
                        switch (e) {
                          case 'selso':
                            context.go(
                                '/room/${widget.roomId}/selso/user/${_myProfile?.userId}');
                          case 'question':
                            context.go('/room/${widget.roomId}/$e');
                          case 'secret':
                            context.go('/room/${widget.roomId}/$e');
                        }

                        print("선택된 컨텐츠 : $e");
                      },
                      backgroundColor: Theme.of(context).colorScheme.surface,
                      textColor: Color(0xFF262627),
                      height: 48.0,
                    ),
                  ),
                ) ??
                [],
          ],
        ),
      ),
    );
  }
}
