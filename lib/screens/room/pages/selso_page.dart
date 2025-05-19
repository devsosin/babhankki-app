import 'package:babhankki_app/core/constants/api_constants.dart';
import 'package:babhankki_app/models/profile/profile.dart';
import 'package:babhankki_app/screens/room/pages/create_selso_page.dart';
import 'package:babhankki_app/screens/room/pages/selso_detail_page.dart';
import 'package:babhankki_app/services/profile/dto/profile_response.dart';
import 'package:babhankki_app/services/profile/profile_service.dart';
import 'package:babhankki_app/services/room/dto/room_response.dart';
import 'package:babhankki_app/services/room/dto/selso_response.dart';
import 'package:babhankki_app/services/room/room_service.dart';
import 'package:babhankki_app/services/room/selso_sevice.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class SelsoPage extends ConsumerStatefulWidget {
  final int roomId;

  SelsoPage({required this.roomId});

  @override
  ConsumerState<SelsoPage> createState() => _SelsoPageState();
}

class _SelsoPageState extends ConsumerState<SelsoPage> {
  Map<int, Selso?> _userSelso = {};
  Room? _currentRoom;
  Profile? _myProfile;

  @override
  void initState() {
    super.initState();
    Future.wait([
      fetchMyProfile(),
      fetchRoom(),
      fetchSelsoList(),
    ]);
  }

  @override
  void dispose() {
    super.dispose();
  }

  // fetchRoom
  Future<void> fetchRoom() async {
    final roomService = ref.read(roomServiceProvider);
    final room = await roomService.getRoom(widget.roomId);
    setState(() {
      _currentRoom = room.data;
    });
  }

  Future<void> fetchMyProfile() async {
    final profileService = ref.read(profileServiceProvider);
    final profile = await profileService.getProfile();
    setState(() {
      _myProfile = profile?.toProfile();
    });
  }

  Future<void> fetchSelsoList() async {
    // 이미 데이터가 있는 경우 다시 요청하지 않음
    if (_userSelso.isNotEmpty) {
      return;
    }

    final selsoService = ref.read(selsoServiceProvider);

    Map<int, Selso?> userSelso = {};

    for (var userId in _currentRoom?.numbers.keys.toList() ?? []) {
      userId = int.parse(userId);
      try {
        final selso = await selsoService.getSelso(widget.roomId, userId);
        userSelso[userId] = selso.data;
      } catch (e) {
        if (userId == _myProfile?.userId) {
          final data = await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => CreateSelsoPage(roomId: widget.roomId),
            ),
          );
          if (data != null) {
            userSelso[userId] = data;
          }
        }
        userSelso[userId] = null;
      }
    }

    setState(() {
      _userSelso = userSelso;
    });
  }

  Widget _buildMateButton(int index) {
    final filteredNumbers = _currentRoom?.numbers.entries
        .where((element) => element.value == index)
        .map((e) => e.key)
        .first;
    if (filteredNumbers == null) {
      return Container();
    }

    final userId = int.parse(filteredNumbers);

    // 이미 데이터가 있는 경우 FutureBuilder 없이 바로 위젯 반환
    print('_userSelso[userId]: ${_userSelso[userId]}');

    return GestureDetector(
      onTap: () async {
        if (_userSelso[userId] != null) {
          final result = await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => SelsoDetailPage(
                roomId: widget.roomId,
                userId: userId,
                indexId: index,
                currentUserId: _myProfile?.userId ?? 0,
              ),
            ),
          );
          setState(() {
            _userSelso[userId] = result;
          });
        }
      },
      child: Container(
        width: 82,
        height: 100,
        decoration: BoxDecoration(
          color: _userSelso[userId] == null
              ? Theme.of(context).colorScheme.surface
              : _userSelso[userId]!.isOpen
                  ? Color(0xFFE0E0E0)
                  : Theme.of(context).colorScheme.primary,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: _userSelso[userId] == null
                ? Theme.of(context).colorScheme.primary
                : Colors.transparent,
          ),
        ),
        child: Center(
          child: Text(
            index.toString() +
                (_userSelso[userId] != null ? '' : '\n(미등록)') +
                (userId == _myProfile?.userId ? '\n(본인)' : ''),
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                color: _userSelso[userId] != null
                    ? _userSelso[userId]!.isOpen
                        ? Color(0xFF9E9E9E)
                        : Theme.of(context).colorScheme.surface
                    : Theme.of(context).colorScheme.primary),
            textAlign: TextAlign.center,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text('자기소개 퀴즈', style: Theme.of(context).textTheme.titleLarge),
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios, color: Color(0xFF262627)),
          onPressed: () => context.go('/room/${widget.roomId}'),
        ),
      ),
      body: Column(
        children: [
          // circlebox
          Container(
            width: 100,
            height: 100,
            decoration: BoxDecoration(
              // color: Colors.grey,
              shape: BoxShape.circle,
            ),
            child:
                _myProfile?.imageKey != null && _myProfile!.imageKey!.isNotEmpty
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
                '${_currentRoom?.numbers[_myProfile?.userId.toString() ?? '']}번',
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
          Text(
            '게임을 진행할 메이트를 선택하세요',
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  color: Color(0xFF757575),
                  fontWeight: FontWeight.bold,
                ),
          ),
          SizedBox(
            height: 20,
          ),
          // flexwrap row 3, row 3 align left
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 36.0),
            child: FutureBuilder(
              future: fetchSelsoList(),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.done) {
                  return Wrap(
                    spacing: 10.0, // 가로 간격
                    runSpacing: 5.0, // 세로 간격
                    alignment: WrapAlignment.start,
                    children: List.generate(
                      _currentRoom?.numbers.length ?? 0,
                      (index) => _buildMateButton(index + 1),
                    ),
                  );
                }
                return Container();
              },
            ),
          ),
        ],
      ),
    );
  }
}

// 자기소개 있으면 번호 선택 페이지
// 자기소개 없으면 진실2가지, 거짓 1가지 입력 후 저장 페이지
