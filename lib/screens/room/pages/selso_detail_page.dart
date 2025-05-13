import 'dart:async';

import 'package:babhankki_app/components/responsive_button.dart';
import 'package:babhankki_app/services/room/dto/selso_response.dart';
import 'package:babhankki_app/services/room/selso_sevice.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class SelsoDetailPage extends ConsumerStatefulWidget {
  final int roomId;
  final int userId;
  final int indexId;

  SelsoDetailPage(
      {required this.roomId, required this.userId, required this.indexId});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() {
    return SelsoDetailPageState();
  }
}

class SelsoDetailPageState extends ConsumerState<SelsoDetailPage> {
  Selso? _selso;
  SelsoAnswer? _selsoAnswer;
  String? _answer;

  @override
  void initState() {
    super.initState();

    fetchSelso().then((value) {
      fetchAnswer();
    });
  }

  @override
  dispose() {
    super.dispose();
  }

  Future<SelsoResponse> fetchSelso() async {
    final selsoService = ref.read(selsoServiceProvider);
    final selso = await selsoService.getSelso(widget.roomId, widget.userId);
    setState(() {
      _selso = selso.data;
    });
    return selso;
  }

  Future<void> fetchAnswer() async {
    final selsoService = ref.read(selsoServiceProvider);
    try {
      final selsoAnswer =
          await selsoService.getAnswer(widget.roomId, _selso!.id);
      setState(() {
        _selsoAnswer = selsoAnswer.data;
        _answer = _selsoAnswer?.answer;
      });
      Timer.periodic(Duration(seconds: 1), (timer) {
        fetchSelso().then((value) {
          if (value.data.isOpen == true) {
            timer.cancel();
          }
        });
      });
    } catch (e) {
      print('fetchAnswer 오류: $e');
    }
  }

  Future<void> createAnswer(String answer) async {
    final selsoService = ref.read(selsoServiceProvider);
    try {
      await selsoService.createAnswer(widget.roomId, _selso!.id, answer);
      // 1초마다 정답 공개했는지 fetchSelso 다시 실행 -> isOpen 체크
      Timer.periodic(Duration(seconds: 1), (timer) {
        fetchSelso().then((value) {
          if (value.data.isOpen == true) {
            timer.cancel();
          }
        });
      });
    } catch (e) {
      print(e);
    }

    // 다시 들어왔을 때도 체크해야함 -> 내 정답
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('자기소개 퀴즈', textAlign: TextAlign.center),
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios, color: Color(0xFF262627)),
          onPressed: () => context.go('/room/${widget.roomId}/selso'),
        ),
      ),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.center,
          spacing: 10.0,
          children: [
            Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Padding(
                  padding: EdgeInsets.symmetric(vertical: 20),
                  child: Text(
                    '${widget.indexId}번님의 거짓은?',
                    style: Theme.of(context).textTheme.headlineMedium,
                  ),
                ),
                SizedBox(
                  height: 20,
                ),
                Image.asset(
                  'assets/icons/thinking-face.gif',
                  width: 140,
                  height: 140,
                ),
                SizedBox(
                  height: 20,
                ),
                if (_selso?.answer != null)
                  ..._selso!.answer.entries.map(
                    (entry) => ResponsiveButton(
                      text: entry.key,
                      onPressed: () {
                        setState(() {
                          _answer = entry.key;
                        });
                      },
                      height: 58,
                      backgroundColor: entry.key == _selsoAnswer?.answer
                          ? Color(0xFFE9F5FE)
                          : Theme.of(context).colorScheme.surface,
                      borderColor: entry.key == _selsoAnswer?.answer
                          ? Color(0xFF2196F3)
                          : _answer == entry.key
                              ? Theme.of(context).colorScheme.primary
                              : Theme.of(context).colorScheme.surface,
                      textColor: Colors.black,
                    ),
                  ),
              ],
            ),
            widget.userId == 1
                ? Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      ResponsiveButton(
                        text: '수정하기',
                        onPressed: () {},
                        backgroundColor: Theme.of(context).colorScheme.primary,
                        textColor: Theme.of(context).colorScheme.surface,
                      ),
                      ResponsiveButton(
                        text: '정답공개',
                        onPressed: () {},
                        backgroundColor: Theme.of(context).colorScheme.primary,
                        textColor: Theme.of(context).colorScheme.surface,
                      ),
                    ],
                  )
                : ResponsiveButton(
                    text: '선택하기',
                    onPressed: () {
                      print(_answer);
                      if (_answer != null) {
                        createAnswer(_answer!);
                      }
                    },
                    backgroundColor: _answer == null
                        ? Theme.of(context).colorScheme.surface
                        : Theme.of(context).colorScheme.primary,
                    textColor: _answer == null
                        ? Theme.of(context).colorScheme.primary
                        : Theme.of(context).colorScheme.surface,
                  ),
          ],
        ),
      ),
    );
  }
}
