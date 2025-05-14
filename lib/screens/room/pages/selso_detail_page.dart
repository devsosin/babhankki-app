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
  final int currentUserId;

  SelsoDetailPage(
      {required this.roomId,
      required this.userId,
      required this.indexId,
      required this.currentUserId});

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
      final id =
          await selsoService.createAnswer(widget.roomId, _selso!.id, answer);
      setState(() {
        _selsoAnswer = SelsoAnswer(answer: answer, id: id);
        _answer = answer;
      });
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
  }

  Future<void> updateSelso() async {
    final selsoService = ref.read(selsoServiceProvider);
    print('updateSelso 호출 ${widget.roomId} ${_selso!.id}');
    await selsoService.updateSelso(widget.roomId, _selso!.id);
    fetchSelso();
  }

  Color getBorderColor(String key) {
    // key는 현재 문장
    final isCorrect = _selso?.answer[_selsoAnswer?.answer] == false;
    final myAnswer = _selsoAnswer?.answer;

    if (_selso?.isOpen == true) {
      if (widget.userId == widget.currentUserId ||
          _selso?.answer[key] == false) {
        return Color(0xFF2196F3);
      }
      if (key == myAnswer) {
        if (isCorrect) {
          return Color(0xFF2196F3);
        } else {
          return Color(0xFFF33838);
        }
      }
    } else {
      if (key == myAnswer || _answer == key) {
        // primary
        return Theme.of(context).colorScheme.primary;
      }
    }

    return Theme.of(context).colorScheme.surface;
  }

  Color getBackgroundColor(String key) {
    final isCorrect = _selso?.answer[_selsoAnswer?.answer] == false;
    final myAnswer = _selsoAnswer?.answer;

    if (_selso?.isOpen == true) {
      if (widget.userId == widget.currentUserId ||
          _selso?.answer[key] == false) {
        return Color(0xFFE9F5FE);
      }
      if (key == myAnswer) {
        if (isCorrect) {
          return Color(0xFFE9F5FE);
        } else {
          return Color(0xFFFEECEC);
        }
      }
    } else {
      if (key == myAnswer || _answer == key) {
        // primary
        return Theme.of(context).colorScheme.primary;
      }
    }

    return Theme.of(context).colorScheme.surface;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('자기소개 퀴즈', textAlign: TextAlign.center),
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios, color: Color(0xFF262627)),
          onPressed: () => Navigator.pop(context, _selso),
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
                  // isOpen이 true면, 정답 상황에 따라 아이콘 전달
                  _selso?.isOpen == true
                      // 본인이면 검사 x, 내 정답이면 동그라미, 아니면 x
                      ? widget.userId == widget.currentUserId
                          ? 'assets/icons/correct.png'
                          : _selso?.answer[_selsoAnswer?.answer] == false
                              ? 'assets/icons/correct.png'
                              : 'assets/icons/wrong.png'
                      : 'assets/icons/thinking-face.gif',
                  width: 140,
                  height: 140,
                ),
                SizedBox(
                  height: 48,
                ),
                if (_selso?.answer != null)
                  Column(
                    spacing: 20.0,
                    children: [
                      ..._selso!.answer.entries.map(
                        (entry) => ResponsiveButton(
                          text: entry.key,
                          onPressed: () {
                            if (_selso?.isOpen == true) {
                              return;
                            }
                            if (widget.userId == widget.currentUserId) {
                              return;
                            }

                            setState(() {
                              _answer = entry.key;
                            });
                          },
                          height: 58,
                          backgroundColor: getBackgroundColor(entry.key),
                          borderColor: getBorderColor(entry.key),
                          textColor: Colors.black,
                        ),
                      ),
                    ],
                  ),
              ],
            ),
            _selso?.isOpen == true
                ? ResponsiveButton(
                    text: '확인',
                    onPressed: () {
                      Navigator.pop(context, _selso);
                    },
                    height: 58,
                    backgroundColor: Theme.of(context).colorScheme.primary,
                    textColor: Theme.of(context).colorScheme.surface,
                  )
                : widget.userId == widget.currentUserId
                    ? Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        spacing: 10.0,
                        children: [
                          Expanded(
                            child: ResponsiveButton(
                              text: '수정하기',
                              onPressed: () {
                                // 생성하기 페이지 (생성 = 수정)
                                print('수정');
                              },
                              height: 58,
                              backgroundColor:
                                  Theme.of(context).colorScheme.primary,
                              textColor: Theme.of(context).colorScheme.surface,
                            ),
                          ),
                          Expanded(
                            child: ResponsiveButton(
                              text: '정답공개',
                              onPressed: () {
                                updateSelso();
                              },
                              height: 58,
                              backgroundColor:
                                  Theme.of(context).colorScheme.primary,
                              textColor: Theme.of(context).colorScheme.surface,
                            ),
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
                        height: 58,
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
