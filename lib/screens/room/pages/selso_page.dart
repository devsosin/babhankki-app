import 'package:babhankki_app/core/constants/api_constants.dart';
import 'package:babhankki_app/models/profile/profile.dart';
import 'package:babhankki_app/screens/room/pages/create_selso_page.dart';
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
  final int userId;

  SelsoPage({required this.roomId, required this.userId});

  @override
  ConsumerState<SelsoPage> createState() => _SelsoPageState();
}

class _SelsoPageState extends ConsumerState<SelsoPage> {
  Selso? _selso;
  bool _isMySelso = true;
  Room? _currentRoom;
  Profile? _myProfile;

  @override
  void initState() {
    super.initState();
    fetchRoom();
    fetchSelso();
    fetchMyProfile();
    // createselsopage가 pop 되어서 상태 변화 감지되면 fetchSelso 호출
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

  Future<void> fetchSelso() async {
    final selsoService = ref.read(selsoServiceProvider);

    try {
      final selso = await selsoService.getSelso(widget.roomId, widget.userId);
      setState(() {
        _selso = selso.data;
      });
    } catch (e) {
      _isMySelso
          ? Navigator.push(
              context,
              MaterialPageRoute(
                  builder: (context) => CreateSelsoPage(roomId: widget.roomId)))
          : print(e);
    }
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
    return GestureDetector(
      onTap: () {
        print('userId: $userId');
      },
      child: Container(
        width: 82,
        height: 100,
        child: Center(
          child: Text(userId.toString()),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('자기소개 퀴즈'),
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
          Text('게임을 진행할 메이트를 선택하세요'),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              _buildMateButton(1),
              _buildMateButton(2),
              _buildMateButton(3),
            ],
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              _buildMateButton(4),
              _buildMateButton(5),
              _buildMateButton(6),
            ],
          ),
        ],
      ),
    );
  }
}

// 자기소개 있으면 번호 선택 페이지
// 자기소개 없으면 진실2가지, 거짓 1가지 입력 후 저장 페이지
