import 'package:babhankki_app/components/responsive_button.dart';
import 'package:babhankki_app/components/responsive_text_field.dart';
import 'package:babhankki_app/services/room/dto/selso_request.dart';
import 'package:babhankki_app/services/room/dto/selso_response.dart';
import 'package:babhankki_app/services/room/selso_sevice.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class CreateSelsoPage extends ConsumerStatefulWidget {
  final int roomId;

  CreateSelsoPage({required this.roomId});

  @override
  ConsumerState<CreateSelsoPage> createState() => CreateSelsoPageState();
}

class CreateSelsoPageState extends ConsumerState<CreateSelsoPage> {
  final TextEditingController _truth1Controller = TextEditingController();
  final TextEditingController _truth2Controller = TextEditingController();
  final TextEditingController _lieController = TextEditingController();

  bool _isSendable = false;

  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    _truth1Controller.dispose();
    _truth2Controller.dispose();
    _lieController.dispose();
    super.dispose();
  }

  // 이미 있는 경우 수정으로

  Future<void> _createSelso() async {
    final selsoService = ref.read(selsoServiceProvider);
    final request = SelsoRequest(
      answer: {
        _truth1Controller.text: true,
        _truth2Controller.text: true,
        _lieController.text: false,
      },
    );

    if (_isSendable) {
      await selsoService.createSelso(widget.roomId, request).then((value) {
        Navigator.pop(
            context,
            Selso(answer: {
              _truth1Controller.text: true,
              _truth2Controller.text: true,
              _lieController.text: false,
            }, id: value, isOpen: false));
      });
    }
  }

  bool checkFields() {
    if (_truth1Controller.text.isEmpty ||
        _truth2Controller.text.isEmpty ||
        _lieController.text.isEmpty) {
      return false;
    }
    if (_truth1Controller.text == _truth2Controller.text ||
        _truth1Controller.text == _lieController.text ||
        _truth2Controller.text == _lieController.text) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('같은 문구를 입력할 수 없습니다.'),
        ),
      );

      return false;
    }
    return true;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title:
            Text('자기소개 퀴즈 생성', style: Theme.of(context).textTheme.titleLarge),
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios, color: Color(0xFF262627)),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  '진실 2가지를 입력해주세요',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                SizedBox(
                  height: 20,
                ),
                ResponsiveTextField(
                  controller: _truth1Controller,
                  hint: '예시: 나는 아침 6시에 일어나는게 습관이다.',
                  onChanged: (value) {
                    setState(() {
                      _isSendable = checkFields();
                    });
                  },
                ),
                SizedBox(
                  height: 10,
                ),
                ResponsiveTextField(
                  controller: _truth2Controller,
                  hint: '예시: 나는 커피를 하루에 3잔 이상 마신다.',
                  onChanged: (value) {
                    setState(() {
                      _isSendable = checkFields();
                    });
                  },
                ),
                SizedBox(
                  height: 40,
                ),
                Text(
                  '거짓 1가지를 입력해주세요',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                SizedBox(
                  height: 20,
                ),
                ResponsiveTextField(
                  controller: _lieController,
                  hint: '예시: 나의 카톡 친구 수는 500명이 넘는다.',
                  onChanged: (value) {
                    setState(() {
                      _isSendable = checkFields();
                    });
                  },
                ),
                SizedBox(
                  height: 40,
                ),
              ],
            ),
            ResponsiveButton(
              text: '등록하기',
              height: 54.0,
              onPressed: _isSendable ? _createSelso : null,
              backgroundColor: _isSendable
                  ? Theme.of(context).colorScheme.primary
                  : Color(0xFFEEEEEE),
              textColor: _isSendable
                  ? Theme.of(context).colorScheme.surface
                  : Color(0xFF929292),
            ),
          ],
        ),
      ),
    );
  }
}
