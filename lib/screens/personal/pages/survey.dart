import 'dart:convert';
import 'dart:math';

import 'package:babhankki_app/components/responsive_button.dart';
import 'package:babhankki_app/core/storage/local_storage.dart';
import 'package:babhankki_app/services/personal/dto/personal_request.dart';
import 'package:babhankki_app/services/personal/dto/personal_response.dart';
import 'package:babhankki_app/services/personal/personal_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class SurveyPage extends ConsumerStatefulWidget {
  final Function() onPressed;
  final Function() onPreviousPressed;
  const SurveyPage(
      {super.key, required this.onPressed, required this.onPreviousPressed});

  @override
  ConsumerState<SurveyPage> createState() => _SurveyPageState();
}

class _SurveyPageState extends ConsumerState<SurveyPage> {
  final ScrollController _scrollController = ScrollController();

  late LocalStorage localStorage;

  List<Question> personalQuestions = [];
  List<PersonalAnswer> personalAnswers = [];
  int questionIndex = 0;
  bool nextButtonEnabled = false;

  // 6개마다 다음 버튼 활성화한 뒤 넘어가야함

  void initState() {
    super.initState();
    // 성향테스트 진행 했을경우 넘어가기 (서버에서 확인)
    fetchPersonalQuestions().then((_) {
      getLocalStorage().then((_) {
        getPersonalAnswers();
      });
    });
  }

  void nextQuestion() {
    setState(() {
      questionIndex = questionIndex + 1;
      nextButtonEnabled = false;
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

  Future<void> savePersonalTest() async {
    final personalService = ref.read(personalServiceProvider);
    await personalService.createPersonalTest(personalAnswers);

    await localStorage.setBool('personalTest', true);
  }

  // 이전 버튼 누르면 삭제, questionIndex -1
  void previousQuestion() {
    setState(() {
      personalAnswers.removeLast();
      questionIndex = questionIndex - 1;
    });
  }

  void getPreviousPage() {
    setState(() {
      if (questionIndex < 6) {
        widget.onPreviousPressed();
      } else {
        // 6으로 나눠진 값
        questionIndex = (questionIndex ~/ 6) * 6 - 1;
      }
    });
  }

  Future<void> getLocalStorage() async {
    localStorage = await LocalStorage.getInstance();
  }

  void savePersonalAnswers() {
    // 로컬스토리지에 진행상황 저장.. 서버에 저장됐는지 체크해야지
    // 서버에 저장됐으면 nextPage, save
    localStorage.setString('personalAnswers', jsonEncode(personalAnswers));
  }

  void getPersonalAnswers() {
    final personalAnswersStr = localStorage.getString('personalAnswers');
    print('personalAnswersStr : $personalAnswersStr');
    if (personalAnswersStr != null) {
      // 이어서 진행하시겠습니까? 모달
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: Text('이어서 진행하시겠습니까?'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                setState(() {
                  personalAnswers = List<PersonalAnswer>.from(
                      jsonDecode(personalAnswersStr)
                          .map((x) => PersonalAnswer.fromJson(x)));
                  questionIndex =
                      personalQuestions.length == personalAnswers.length
                          ? personalQuestions.length - 1
                          : personalAnswers.length;
                  if (questionIndex == personalQuestions.length - 1) {
                    nextButtonEnabled = true;
                  }
                });
              },
              child: Text('이어하기'),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                // 로컬스토리지 삭제
                localStorage.remove('personalAnswers');
              },
              child: Text('새로하기'),
            ),
          ],
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    if (personalQuestions.isEmpty) {
      return Center(
        child: CircularProgressIndicator(),
      );
    }
    return Scaffold(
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
      body: SingleChildScrollView(
        controller: _scrollController,
        child: Padding(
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
                  // questionIndex 6으로 나눈 것  0~6, 6~12, 12~length
                  for (int i = (questionIndex ~/ 6) * 6;
                      i <
                          min((questionIndex ~/ 6 + 1) * 6,
                              personalQuestions.length);
                      i++)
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
              for (int i = (questionIndex ~/ 6) * 6; i < questionIndex + 1; i++)
                Container(
                  padding: EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: i == questionIndex
                        ? Theme.of(context).primaryColor.withOpacity(0.1)
                        : Colors.white,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  // 5 radio buttons
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: EdgeInsets.all(10.0),
                        child: Text(
                          personalQuestions.isNotEmpty
                              ? '${personalQuestions[i].question}'
                              : '',
                          style: TextStyle(
                            fontFamily: 'Pretendard',
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                          ),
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

                                  if (_scrollController
                                          .position.maxScrollExtent <=
                                      0) {
                                    null;
                                  } else {
                                    _scrollController.animateTo(
                                      _scrollController
                                              .position.maxScrollExtent +
                                          100,
                                      duration: Duration(milliseconds: 300),
                                      curve: Curves.easeInOut,
                                    );
                                  }
                                  savePersonalAnswers();

                                  if (i == questionIndex) {
                                    if (questionIndex % 6 == 5 ||
                                        questionIndex ==
                                            personalQuestions.length - 1) {
                                      nextButtonEnabled = true;
                                    } else {
                                      nextQuestion();
                                    }
                                  }
                                });
                              },
                            ),
                        ],
                      ),
                    ],
                  ),
                ),
              SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: ResponsiveButton(
                      onPressed: () {
                        getPreviousPage();
                      },
                      text: '이전',
                      backgroundColor: Theme.of(context).primaryColor,
                      textColor: Colors.white,
                    ),
                  ),
                  SizedBox(width: 10.0),
                  Expanded(
                    child: ResponsiveButton(
                      borderColor: nextButtonEnabled
                          ? Colors.transparent
                          : Theme.of(context).primaryColor,
                      backgroundColor: nextButtonEnabled
                          ? Theme.of(context).primaryColor
                          : Colors.white,
                      onPressed: () {
                        if (nextButtonEnabled) {
                          if (questionIndex == personalQuestions.length - 1) {
                            savePersonalTest().then((_) {
                              widget.onPressed();
                            });
                          } else {
                            nextQuestion();
                          }
                        }
                      },
                      text: questionIndex == personalQuestions.length - 1
                          ? '완료'
                          : '다음',
                      textColor: nextButtonEnabled
                          ? Colors.white
                          : Theme.of(context).primaryColor,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
