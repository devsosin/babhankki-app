import 'package:babhankki_app/components/responsive_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class QuestionResultPage extends ConsumerStatefulWidget {
  final int roomId;
  final String selectedSubject;

  QuestionResultPage({required this.roomId, required this.selectedSubject});

  @override
  ConsumerState<QuestionResultPage> createState() => _QuestionResultPageState();
}

class _QuestionResultPageState extends ConsumerState<QuestionResultPage> {
  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text('오늘의 한끼 주제', style: Theme.of(context).textTheme.titleLarge),
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios, color: Color(0xFF262627)),
          onPressed: () => Navigator.pop(context),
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
              child: Text('오늘의 한 끼 주제는?',
                  style: Theme.of(context).textTheme.headlineMedium),
            ),
            SizedBox(
              height: 20,
            ),
            Image.asset(
              'assets/icons/question_result.gif',
              width: 140,
              height: 140,
            ),
            SizedBox(
              height: 20,
            ),
            ResponsiveButton(
              text: widget.selectedSubject,
              onPressed: () {},
              height: 58,
              backgroundColor: Colors.white,
              borderColor: Theme.of(context).colorScheme.primary,
              textColor: Colors.black,
            ),
          ],
        ),
      ),
    );
  }
}
