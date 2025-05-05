import 'dart:async';
import 'package:babhankki_app/screens/personal/components/image_uploader.dart';

import 'package:babhankki_app/components/responsive_button.dart';
import 'package:babhankki_app/components/responsive_text_field.dart';
import 'package:babhankki_app/screens/personal/components/region_card.dart';
import 'package:babhankki_app/screens/personal/components/select_box.dart';
import 'package:babhankki_app/services/profile/dto/profile_request.dart';
import 'package:babhankki_app/services/profile/profile_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ProfilePage extends ConsumerStatefulWidget {
  final Function() onPressed;
  const ProfilePage({super.key, required this.onPressed});

  @override
  ConsumerState<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends ConsumerState<ProfilePage> {
  static const MAX_NICKNAME_LENGTH = 20;

  int progress = 0;
  bool isNextButtonEnabled = false;

  final List<String> regions = [
    '강남',
    '을지로',
    '성수',
    '홍대',
  ];
  List<String> selectedRegions = [];

  String nickname = '';
  bool? nicknameValid;
  Timer? _debounceTimer;

  String mbti = '____';
  List<String> mbtiList = ['EI', 'SN', 'TF', 'JP'];

  String selectedJob = '';

  String s3Key = '';

  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    _debounceTimer?.cancel();
    super.dispose();
  }

  void nextStep() {
    if (progress == 4) {
      saveProfile().then((isSuccess) {
        if (isSuccess) {
          widget.onPressed();
        } else {
          print('❌ 프로필 저장 실패');
          setState(() {
            isNextButtonEnabled = true;
          });
        }
      });
      return;
    }
    setState(() {
      progress++;
    });
  }

  Future<bool> saveProfile() async {
    final profileService = ref.read(profileServiceProvider);
    try {
      // 이미지 키를 정확히 5자리로 제한 (서버 요구사항)
      String limitedProofKey = s3Key;
      if (s3Key.isNotEmpty) {
        // UUID에서 하이픈 제거 후 알파벳과 숫자만 추출
        final uuidPart = s3Key.split('.').first;
        // 하이픈 제거
        final cleanUuid = uuidPart.replaceAll('-', '');
        // 처음 5자 추출
        limitedProofKey = cleanUuid.substring(0, 5);
        print('이미지 키 길이 제한 (정확히 5자): $s3Key -> $limitedProofKey');
      }

      await profileService.createProfile(ProfileRequest(
          nickname: nickname,
          regions: selectedRegions.join(','),
          mbti: mbti,
          proofKey: limitedProofKey));
      return true;
    } catch (e) {
      print('프로필 저장 실패: $e');
      return false;
    }
  }

  Future<void> checkNickname() async {
    if (nickname.isEmpty) return;

    final profileService = ref.read(profileServiceProvider);
    final result = await profileService.checkNickname(nickname);
    setState(() {
      nicknameValid = result;
      isNextButtonEnabled = result;
    });
  }

  void checkMbti() {
    setState(() {
      isNextButtonEnabled = !mbti.contains('_');
    });
  }

  _buildHeader(bool isRequired, String title, String description) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (isRequired)
          Text(
            '*필수 응답',
            style: TextStyle(
              fontFamily: 'Pretendard',
              fontSize: 14,
              fontWeight: FontWeight.w400,
              color: Theme.of(context).colorScheme.secondary,
            ),
          ),
        SizedBox(height: 5),
        Text(
          title,
          style: TextStyle(
            fontFamily: 'Pretendard',
            fontSize: 20,
            fontWeight: FontWeight.w600,
          ),
        ),
        SizedBox(height: 8),
        Text(
          description,
          style: TextStyle(
            fontFamily: 'Pretendard',
            fontSize: 12,
            fontWeight: FontWeight.w400,
            color: Color(0xFF808080),
          ),
        ),
        SizedBox(height: 40),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        title: Text('설문'),
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios, color: Color(0xFF262627)),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SafeArea(
          child: Padding(
        padding: EdgeInsets.all(20),
        child: switch (progress) {
          0 => Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildHeader(true, '선호지역을 알려주세요', '선호 지역을 알려주세요.'),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('1~4개 보기 선택',
                        style: TextStyle(
                          fontFamily: 'Pretendard',
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                          color: Color(0xFF757575),
                        )),
                    GestureDetector(
                      onTap: () {
                        setState(() {
                          selectedRegions = [];
                          isNextButtonEnabled = false;
                        });
                      },
                      child: Row(
                        children: [
                          Icon(Icons.restart_alt_rounded,
                              color: Color(0xFF757575)),
                          Text('선택 초기화',
                              style: TextStyle(
                                fontFamily: 'Pretendard',
                                fontSize: 14,
                                fontWeight: FontWeight.w400,
                                color: Color(0xFF757575),
                              )),
                        ],
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 20),
                ...regions.map((region) => RegionCard(
                      region: region,
                      isSelected: selectedRegions.contains(region),
                      onTap: (region) {
                        setState(() {
                          if (selectedRegions.contains(region)) {
                            selectedRegions.remove(region);
                          } else {
                            selectedRegions.add(region);
                          }
                          isNextButtonEnabled = selectedRegions.isNotEmpty;
                        });
                      },
                    )),
              ],
            ),
          1 => Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildHeader(true, '닉네임을 설정해주세요', '닉네임을 설정해주세요.'),
                ResponsiveTextField(
                  label: '닉네임',
                  hint: '닉네임을 입력해주세요',
                  controller: nicknameValid == true
                      ? TextEditingController(text: nickname)
                      : null,
                  onChanged: (value) {
                    setState(() {
                      nickname = value;
                      nicknameValid = null;
                      isNextButtonEnabled = false;
                    });

                    // 이전 타이머 취소
                    _debounceTimer?.cancel();

                    // 새 타이머 설정 (입력이 멈추면 자동으로 실행)
                    _debounceTimer = Timer(Duration(seconds: 1), () {
                      checkNickname();
                    });
                  },
                  onSubmitted: (value) {
                    _debounceTimer?.cancel();
                    checkNickname();
                  },
                ),
                SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      nickname.isEmpty
                          ? '1글자 이상 20글자 이하로 입력해주세요.'
                          : nicknameValid == true
                              ? '사용 가능한 닉네임입니다.'
                              : nicknameValid == false
                                  ? '이미 존재하는 닉네임입니다.'
                                  : '',
                      style: TextStyle(
                          fontFamily: 'Pretendard',
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: nickname.isEmpty
                              ? Color(0xFF757575)
                              : nicknameValid == true
                                  ? Color(0xFF5BAF63)
                                  : Color(0xFFF33838)
                          // nicknameValid == false
                          //     ?
                          //     : Color(0xFF757575),
                          ),
                    ),
                    Text(
                      '${nickname.length} / $MAX_NICKNAME_LENGTH',
                      style: TextStyle(
                        fontFamily: 'Pretendard',
                        fontSize: 12,
                        fontWeight: FontWeight.w400,
                        color: Color(0xFF757575),
                      ),
                    ),
                  ],
                )
              ],
            ),
          2 => Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildHeader(false, 'MBTI를 선택해주세요', '나와 잘맞는 메이트를 매칭해드릴게요!'),
                SizedBox(height: 20),
                for (int i = 0; i < mbtiList.length; i++)
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    spacing: 20,
                    children: [
                      for (String t in mbtiList[i].split(''))
                        Expanded(
                          child: GestureDetector(
                            onTap: () {
                              setState(() {
                                if (mbti.contains(t)) {
                                  mbti = mbti.replaceRange(i, i + 1, '_');
                                } else {
                                  mbti = mbti.replaceRange(i, i + 1, t);
                                }
                                checkMbti();
                              });
                            },
                            child: Container(
                              height: 58.0,
                              margin: EdgeInsets.only(bottom: 12),
                              decoration: BoxDecoration(
                                color: mbti.contains(t)
                                    ? Color(0xFFFFF4E6)
                                    : Colors.white,
                                borderRadius: BorderRadius.circular(10),
                                border: Border.all(
                                  color: mbti.contains(t)
                                      ? Color(0xFFE67624)
                                      : Color(0xFFE0E0E0),
                                ),
                              ),
                              child: Center(
                                child: Text(t,
                                    style: TextStyle(
                                      fontFamily: 'Pretendard',
                                      fontSize: 14,
                                      fontWeight: FontWeight.w600,
                                      color: mbti.contains(t)
                                          ? Color(0xFFE67624)
                                          : Color(0xFF9E9E9E),
                                    )),
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
              ],
            ),
          3 => Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildHeader(false, '소속을 설정해주세요', '현재 소속을 알려주세요.'),
                SizedBox(height: 20),
                SelectBox(
                  hint: '소속을 선택해주세요',
                  items: ['직장인', '대학생', '취업준비생', '프리랜서', '자영업'],
                  onChanged: (value) {
                    setState(() {
                      selectedJob = value;
                      if (selectedJob.isEmpty) {
                        isNextButtonEnabled = false;
                      } else {
                        isNextButtonEnabled = true;
                      }
                    });
                  },
                  selectedValue: selectedJob,
                ),
              ],
            ),
          4 => Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildHeader(true, '인증 파일을 업로드 해주세요',
                    '명함, 사원증, 학생증, 재직/재학 증명성 등\n소속을 인증할 수 있는 이미지를 업로드 해주세요.'),
                SizedBox(height: 20),
                ImageUploader(
                  isUploaded: s3Key.isNotEmpty,
                  onUploaded: (key) {
                    setState(() {
                      print('key : $key');
                      s3Key = key;
                      isNextButtonEnabled = true;
                    });
                  },
                  onReset: () {
                    setState(() {
                      s3Key = '';
                      isNextButtonEnabled = false;
                    });
                  },
                ),
                SizedBox(height: 10),
                Row(
                  children: [
                    Text('10MB',
                        style: TextStyle(
                          fontFamily: 'Pretendard',
                          fontSize: 12,
                          fontWeight: FontWeight.w400,
                          color: Theme.of(context).colorScheme.primary,
                        )),
                    Text(' 이하의 이미지 파일만 등록할 수 있습니다. (JPG, PNG)',
                        style: TextStyle(
                          fontFamily: 'Pretendard',
                          fontSize: 12,
                          fontWeight: FontWeight.w400,
                          color: Color(0xFF757575),
                        )),
                  ],
                ),
              ],
            ),
          _ => Container(),
        },
      )),
      // bottom buttons 이전, 다음
      bottomNavigationBar: Container(
        // height: 80,
        padding: EdgeInsets.all(20.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: ResponsiveButton(
                text: '이전',
                onPressed: () {
                  setState(() {
                    if (progress > 0) {
                      progress--;
                      isNextButtonEnabled = true;
                    }
                  });
                },
                backgroundColor: Colors.white,
                textColor: Color(0xFF262627),
                height: 48,
              ),
            ),
            SizedBox(width: 10),
            Expanded(
              child: ResponsiveButton(
                text: '다음',
                onPressed: isNextButtonEnabled
                    ? () {
                        nextStep();
                        isNextButtonEnabled = false;
                      }
                    : null,
                backgroundColor: Color(0xFFE67624),
                textColor: Colors.white,
                height: 48,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
