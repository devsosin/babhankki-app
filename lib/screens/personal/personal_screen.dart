import 'dart:math';

import 'package:babhankki_app/components/responsive_button.dart';
import 'package:babhankki_app/screens/personal/pages/start.dart';
import 'package:babhankki_app/services/personal/dto/personal_request.dart';
import 'package:babhankki_app/services/personal/dto/personal_response.dart';
import 'package:babhankki_app/services/personal/personal_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class PersonalScreen extends ConsumerStatefulWidget {
  @override
  ConsumerState<PersonalScreen> createState() => _PersonalScreenState();
}

class _PersonalScreenState extends ConsumerState<PersonalScreen> {
  int pageIndex = 0;
  int questionIndex = 0;

  List<Question> personalQuestions = [];

  // 로컬스토리지에 진행상황 저장해놓기 -> fromJson으로 가져올 수 있어야함..?
  // questionId, answer

  List<PersonalAnswer> personalAnswers = [];

  @override
  void initState() {
    super.initState();
    pageIndex = 0;
    fetchPersonalQuestions();
  }

  void nextPage(int index) {
    setState(() {
      pageIndex = index + 1;
    });
  }

  void nextQuestion() {
    setState(() {
      questionIndex = questionIndex + 1;
    });
  }

  Future<void> fetchPersonalQuestions() async {
    final personalService = ref.read(personalServiceProvider);
    final personalQuestionResponse =
        await personalService.getPersonalQuestions();
    setState(() {
      personalQuestions = personalQuestionResponse.questions;
      print('성향 테스트 질문들 : $personalQuestions');
    });
  }

  // 이전 버튼 누르면 삭제, questionIndex -1
  void previousQuestion() {
    setState(() {
      personalAnswers.removeLast();
      questionIndex = questionIndex - 1;
    });
  }

  // 7개째에서 이전 버튼 누르면 questionIndex 6으로.. 음.. 이미 쌓여있던건 어떻게해야되지?
  // build에 들어가는 index 구분해서 넣어야겠는데..?

  // 12개 다 했으면 넘어가기 (다음페이지 -> 관심사)
  // 만약에 다시 껐다가 킬경우 데이터 가지고 있다가 바로 넘어가게
  // 관심사페이지에서는 이전 누르면 성향테스트 페이지로..

  @override
  Widget build(BuildContext context) {
    if (pageIndex == 0) {
      return StartPage(onPressed: nextPage);
    }
    return Scaffold(
      // scrollable
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        title: Text(
          "성향 테스트",
          style: TextStyle(
            fontFamily: 'Pretendard',
            fontSize: 16,
            fontWeight: FontWeight.w600,
            height: 22 / 16,
            color: Colors.black,
          ),
        ),
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios, color: Color(0xFF262627)),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            Container(
              width: MediaQuery.of(context).size.width,
              padding: EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.grey.shade200, // 연한 색으로
                borderRadius: BorderRadius.circular(10),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('나의 의사소통 유형은?',
                      style: TextStyle(
                        fontFamily: 'Pretendard',
                        fontSize: 20,
                        fontWeight: FontWeight.w600,
                      )),
                  SizedBox(height: 10),
                  Text('성향 테스트를 통해 의사소통 유형을 확인해보세요',
                      style: TextStyle(
                        fontFamily: 'Pretendard',
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                      )),
                ],
              ),
            ),
            SizedBox(height: 20),

            // progress bars

            Row(
              mainAxisSize: MainAxisSize.max,
              spacing: 4.0,
              children: [
                for (int i = (pageIndex - 1) * 6; i < (pageIndex) * 6; i++)
                  Expanded(
                    child: Container(
                      height: 4,
                      decoration: BoxDecoration(
                        // index보다 작거나 같으면 primaryColor, 크면 grey
                        color: i <= questionIndex
                            ? Theme.of(context).primaryColor
                            : Colors.grey,
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),
              ],
            ),

            SizedBox(height: 20),

            // 질문, 답변
            for (int i = (pageIndex - 1) * 6;
                i < min(questionIndex + 1, personalQuestions.length);
                i++)
              Container(
                padding: EdgeInsets.all(10),
                decoration: BoxDecoration(
                  // questionIndex랑 같으면 primary 아니면 흰색
                  color: i == questionIndex
                      ? Theme.of(context).primaryColor.withOpacity(0.1)
                      : Colors.white,
                  borderRadius: BorderRadius.circular(10),
                ),
                // 5 radio buttons
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${personalQuestions[i].question}',
                      style: TextStyle(
                        fontFamily: 'Pretendard',
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    SizedBox(height: 10),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        for (int j = 1; j <= 5; j++)
                          Radio<int>(
                            value: j,
                            groupValue: i < personalAnswers.length &&
                                    personalAnswers[i].questionId ==
                                        personalQuestions[i].id
                                ? personalAnswers[i].answer
                                : null,
                            activeColor: Theme.of(context).primaryColor,
                            onChanged: (v) {
                              if (v == null) return;
                              setState(() {
                                // 현재 질문의 인덱스가 이미 답변 목록에 있는지 확인
                                if (i < personalAnswers.length) {
                                  // 기존 답변 업데이트
                                  personalAnswers[i] = PersonalAnswer(
                                      questionId: personalQuestions[i].id,
                                      answer: v);
                                } else {
                                  // 새 답변 추가
                                  personalAnswers.add(PersonalAnswer(
                                      questionId: personalQuestions[i].id,
                                      answer: v));
                                }

                                print('성향 테스트 답변 : $personalAnswers');
                                if (i == questionIndex) {
                                  nextQuestion();
                                }
                              });
                            },
                          ),
                      ],
                    ),
                  ],
                ),
              ),
            if (questionIndex == (pageIndex) * 6)
              ResponsiveButton(
                onPressed: () {
                  nextPage(questionIndex);
                },
                text: '다음',
                backgroundColor: Theme.of(context).primaryColor,
                textColor: Colors.white,
              ),
          ],
        ),
      ),
    );
  }
}
