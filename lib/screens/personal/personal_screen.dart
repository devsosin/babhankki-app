import 'package:babhankki_app/core/storage/local_storage.dart';
import 'package:babhankki_app/screens/personal/pages/interest.dart';
import 'package:babhankki_app/screens/personal/pages/profile.dart';
import 'package:babhankki_app/screens/personal/pages/start.dart';
import 'package:babhankki_app/screens/personal/pages/survey.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class PersonalScreen extends ConsumerStatefulWidget {
  @override
  ConsumerState<PersonalScreen> createState() => _PersonalScreenState();
}

class _PersonalScreenState extends ConsumerState<PersonalScreen> {
  late LocalStorage localStorage;

  int pageIndex = 0;
  int questionIndex = 0;

  @override
  void initState() {
    super.initState();
    getLocalStorage().then((_) {
      if (localStorage.getBool('interestTest') == true) {
        setState(() {
          pageIndex = 3;
          return;
        });
      }
      if (localStorage.getBool('personalTest') == true) {
        setState(() {
          pageIndex = 2;
        });
      }
    });
  }

  Future<void> getLocalStorage() async {
    localStorage = await LocalStorage.getInstance();
  }

  void nextPage() {
    setState(() {
      pageIndex++;
      if (pageIndex == 4) {
        Future.wait([
          localStorage.remove('interestTest'),
          localStorage.remove('personalTest'),
        ]).then((_) {
          // 성향테스트 종료 후 온보딩 페이지 이동
          context.go('/onboarding');
        });
      }
    });
  }

  void previousPage() {
    setState(() {
      pageIndex -= 1;
    });
  }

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
    } else if (pageIndex == 3) {
      return ProfilePage(onPressed: nextPage);
    }

    return Container();
  }
}
