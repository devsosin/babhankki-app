import 'package:babhankki_app/components/responsive_button.dart';
import 'package:babhankki_app/components/responsive_text_field.dart';
import 'package:babhankki_app/screens/personal/components/select_box.dart';
import 'package:babhankki_app/services/room/dto/room_response.dart';
import 'package:babhankki_app/services/room/dto/secret_request.dart';
import 'package:babhankki_app/services/room/dto/secret_response.dart';
import 'package:babhankki_app/services/room/room_service.dart';
import 'package:babhankki_app/services/room/secret_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class SecretPage extends ConsumerStatefulWidget {
  final int roomId;

  SecretPage({required this.roomId});

  @override
  ConsumerState<SecretPage> createState() => _SecretPageState();
}

class _SecretPageState extends ConsumerState<SecretPage> {
  Room? _currentRoom;
  int _selectedUserId = 0;
  String _selectedIndex = '';
  String _selectedReason = '';
  String _selectedAppeal = '';
  SecretData? _secret;
  bool _isSendable = false;

  @override
  void initState() {
    super.initState();
    _getRoomInfo();
    _getSecret();
  }

  void _checkSendable() {
    if (_selectedUserId != 0 &&
        _selectedReason != '' &&
        _selectedAppeal != '') {
      setState(() {
        _isSendable = true;
      });
    }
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

  Future<void> _getSecret() async {
    final secretService = ref.read(secretServiceProvider);
    final secretResponse = await secretService.getSecret(widget.roomId);
    print('🔄 비밀 조회 결과 : $secretResponse');
    setState(() {
      _secret = secretResponse.data;
    });
  }

  Future<void> _createSecretHeart() async {
    final secretService = ref.read(secretServiceProvider);
    await secretService.createSecretHeart(
      widget.roomId,
      _secret?.secretId ?? 0,
      SecretHeartRequest(
        targetId: _selectedUserId,
        reason: _selectedReason,
        appeal: _selectedAppeal,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          centerTitle: true,
          title: Text('비밀 투표', style: Theme.of(context).textTheme.titleLarge),
          leading: IconButton(
            icon: Icon(Icons.arrow_back_ios, color: Color(0xFF262627)),
            onPressed: () => context.go('/room/${widget.roomId}'),
          ),
        ),
        body: Container(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.center,
            spacing: 20.0,
            children: [
              SizedBox(height: 20),
              Image.asset(
                'assets/icons/shushing-face.gif',
                width: 140,
                height: 140,
              ),
              SizedBox(height: 20),
              Text(
                _secret?.question ?? '비밀투표할 상대방을 선택해주세요',
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              SelectBox(
                hint: '비밀투표할 상대방을 선택해주세요',
                items: List.generate(
                  6,
                  (index) => '${index + 1}번님',
                ),
                selectedValue: _selectedIndex,
                onChanged: (value) {
                  final idx = int.parse(value[0]);
                  final filteredNumbers = _currentRoom?.numbers.entries
                      .where((element) => element.value == idx)
                      .map((e) => e.key)
                      .first;

                  if (filteredNumbers == null) {
                    return;
                  }

                  final userId = int.parse(filteredNumbers);
                  print('비밀투표 선택 $userId');
                  setState(() {
                    _selectedUserId = userId;
                    _selectedIndex = value;
                    _checkSendable();
                  });
                },
              ),
              Text(
                '선택한 이유는?',
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              ResponsiveTextField(
                hint: '예시: 분위기 메이커',
                onChanged: (value) {
                  setState(() {
                    _selectedReason = value;
                    _checkSendable();
                  });
                },
                minLines: 1,
                maxLines: 2,
              ),
              Text(
                '상대방에게 본인은?',
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              ResponsiveTextField(
                hint: '예시: 숨은 꼬마',
                onChanged: (value) {
                  setState(() {
                    _selectedAppeal = value;
                    _checkSendable();
                  });
                },
                minLines: 1,
                maxLines: 2,
              ),
            ],
          ),
        ),
        bottomNavigationBar: ResponsiveButton(
          text: '보내기',
          onPressed: _isSendable ? _createSecretHeart : null,
          height: 58,
          backgroundColor: _isSendable
              ? Theme.of(context).colorScheme.primary
              : Theme.of(context).colorScheme.surface,
          textColor: _isSendable
              ? Theme.of(context).colorScheme.surface
              : Color(0xFF9E9E9E),
        ));
  }
}
