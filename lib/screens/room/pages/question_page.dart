import 'dart:async';

import 'package:babhankki_app/components/responsive_button.dart';
import 'package:babhankki_app/models/profile/profile.dart';
import 'package:babhankki_app/screens/room/pages/question_result_page.dart';
import 'package:babhankki_app/services/profile/dto/profile_response.dart';
import 'package:babhankki_app/services/profile/profile_service.dart';
import 'package:babhankki_app/services/room/dto/question_response.dart';
import 'package:babhankki_app/services/room/dto/room_response.dart';
import 'package:babhankki_app/services/room/question_service.dart';
import 'package:babhankki_app/services/room/room_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class QuestionPage extends ConsumerStatefulWidget {
  final int roomId;

  QuestionPage({required this.roomId});

  @override
  ConsumerState<QuestionPage> createState() => _QuestionPageState();
}

class _QuestionPageState extends ConsumerState<QuestionPage> {
  Room? _currentRoom;
  Profile? _myProfile;
  List<Question> _questions = [];
  int _currentQuestionId = 0;
  List<int> _votes = [];
  Timer? _timer;

  @override
  void initState() {
    super.initState();

    Future.wait([
      _getRoomInfo(),
      _getQuestions(),
      _getProfile(),
    ]).then((_) {
      // 내가 투표했던 것 확인되어야함... userId도 같이 넘겨야할듯
      _getVotes();
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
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

  Future<void> _getQuestions() async {
    final questionService = ref.read(questionServiceProvider);
    final questionResponse = await questionService.getQuestions(widget.roomId);
    print('🔄 한끼 주제 조회 결과 : $questionResponse');
    setState(() {
      _questions = questionResponse.data.questions;
    });
  }

  Future<void> _createVote(int questionId) async {
    final questionService = ref.read(questionServiceProvider);
    await questionService.createVote(widget.roomId, questionId);

    // 한번 더 요청 들어오면 기존 타이머 cancle
    _timer?.cancel();
    setState(() {
      _timer = Timer.periodic(Duration(seconds: 1), (timer) {
        _getVotes();
      });
    });

    Timer.periodic(Duration(seconds: 1), (timer) {
      if (timer.tick == 10) {
        // _votes는 questionId들로 이루어짐 [3, 5, 3, 9, 5, 5]
        // 가장 투표 많이 된 id 카운트

        // 가장 많이 투표된 questionId 찾기
        final mostVotedQuestionId = _votes
            .fold<Map<int, int>>({}, (map, id) {
              map[id] = (map[id] ?? 0) + 1;
              return map;
            })
            .entries
            .reduce((a, b) => a.value > b.value ? a : b)
            .key;

        print('🔄 가장 많이 투표된 questionId : $mostVotedQuestionId');

        // 가장 많이 투표된 질문 찾기
        final mostVotedQuestion = _questions.firstWhere(
          (question) => question.id == mostVotedQuestionId,
        );

        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => QuestionResultPage(
              roomId: widget.roomId,
              selectedSubject: mostVotedQuestion.question,
            ),
          ),
        );
        timer.cancel();
      }
    });
  }

  Future<void> _getVotes() async {
    final questionService = ref.read(questionServiceProvider);
    final voteResponse = await questionService.getVotes(widget.roomId);
    print('🔄 한끼 주제 투표 조회 결과 : $voteResponse');
    setState(() {
      _votes = voteResponse.data.answers.map((vote) => vote.answer).toList();

      _currentQuestionId = voteResponse.data.answers
          .firstWhere((vote) => vote.userId == _myProfile?.userId,
              orElse: () => Vote(userId: 0, answer: 0))
          .answer;
    });
    if (voteResponse.data.answers.length == _currentRoom?.numbers.length) {
      _timer?.cancel();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text('오늘의 한끼 주제', style: Theme.of(context).textTheme.titleLarge),
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios, color: Color(0xFF262627)),
          onPressed: () => context.go('/room/${widget.roomId}'),
        ),
      ),
      body: Container(
        padding: EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Padding(
              padding: EdgeInsets.all(20.0),
              child: Text('함께할 주제를 선택해주세요',
                  style: Theme.of(context).textTheme.headlineMedium),
            ),
            SizedBox(
              height: 20,
            ),
            Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.center,
              spacing: 24.0,
              children: [
                ..._questions.map(
                  (question) => Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    spacing: 5.0,
                    children: [
                      ResponsiveButton(
                        text: question.question,
                        onPressed: () {
                          _createVote(question.id);
                          setState(() {
                            _currentQuestionId = question.id;
                          });
                        },
                        height: 58,
                        // pressed check
                        backgroundColor: _currentQuestionId == question.id
                            ? Color(0xFFFFF4E6)
                            : Colors.white,
                        borderColor: _currentQuestionId == question.id
                            ? Theme.of(context).colorScheme.primary
                            : Colors.white,
                        textColor: Colors.black,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Text(
                            '${_votes.where((vote) => vote == question.id).length}',
                            style: Theme.of(context)
                                .textTheme
                                .bodyMedium
                                ?.copyWith(
                                    color:
                                        Theme.of(context).colorScheme.primary),
                          ),
                          Text(
                            ' / ${_currentRoom?.numbers.length}명',
                            style: Theme.of(context).textTheme.bodyMedium,
                          ),
                        ],
                      ),
                    ],
                  ),
                )
              ],
            )
          ],
        ),
      ),
    );
  }
}
