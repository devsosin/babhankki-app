import 'package:babhankki_app/core/storage/local_storage.dart';
import 'package:babhankki_app/screens/personal/pages/interest.dart';
import 'package:babhankki_app/screens/personal/pages/start.dart';
import 'package:babhankki_app/screens/personal/pages/survey.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class PersonalScreen extends ConsumerStatefulWidget {
  @override
  ConsumerState<PersonalScreen> createState() => _PersonalScreenState();
}

class _PersonalScreenState extends ConsumerState<PersonalScreen> {
  late LocalStorage localStorage;

  int pageIndex = 0;
  int questionIndex = 0;

  // 로컬스토리지에 진행상황 저장해놓기 -> fromJson으로 가져올 수 있어야함..?
  // questionId, answer

  @override
  void initState() {
    super.initState();
    setState(() {
      getLocalStorage().then((_) {
        if (localStorage.getBool('personalTest') == true) {
          pageIndex = 2;
        }
        if (localStorage.getBool('interestTest') == true) {
          pageIndex = 3;
        }
      });
    });
  }

  Future<void> getLocalStorage() async {
    localStorage = await LocalStorage.getInstance();
  }

  void nextPage() {
    setState(() {
      pageIndex += 1;
    });
  }

  void previousPage() {
    setState(() {
      pageIndex -= 1;
    });
  }

  // 7개째에서 이전 버튼 누르면 questionIndex 6으로.. 음.. 이미 쌓여있던건 어떻게해야되지?
  // build에 들어가는 index 구분해서 넣어야겠는데..?

  // 12개 다 했으면 넘어가기 (다음페이지 -> 관심사)
  // 만약에 다시 껐다가 킬경우 데이터 가지고 있다가 바로 넘어가게
  // 관심사페이지에서는 이전 누르면 성향테스트 페이지로.. 그냥 여기서 페이지만 나눠서 진행?
  // interest..랑.. 음

  @override
  Widget build(BuildContext context) {
    if (pageIndex == 0) {
      return StartPage(onPressed: nextPage);
    } else if (pageIndex == 1) {
      return SurveyPage(onPressed: nextPage, onPreviousPressed: previousPage);
    } else if (pageIndex == 2) {
      return InterestPage(
        onPressed: nextPage,
        onPreviousPressed: previousPage,
      );
    }

    return Container();
  }
}
