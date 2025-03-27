import 'package:flutter/material.dart';
import 'notification_screen.dart';
import '../components/custom_bottom_bar.dart';

import 'dart:developer' as developer;

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;

  @override
  void initState() {
    super.initState();
    developer.log('HomeScreen - Current Index: $_currentIndex');
  }

  void _onTabTapped(int index) {
    setState(() {
      _currentIndex = index;
      developer.log('HomeScreen - Current Index changed to: $_currentIndex');
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          SizedBox(height: 56),
          _buildAppBar(),
          Expanded(
            child: SingleChildScrollView(
              child: Column(children: [_buildBanner(), _buildNoMatchSection()]),
            ),
          ),
        ],
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.3),
              blurRadius: 1,
              offset: Offset(0, -1),
            ),
          ],
        ),
        child: CustomBottomBar(
          currentIndex: _currentIndex,
          onTap: _onTabTapped,
        ),
      ),
    );
  }

  Widget _buildAppBar() {
    return Container(
      height: 40,
      padding: EdgeInsets.symmetric(horizontal: 20, vertical: 5),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // 로고
          Row(
            children: [
              Text(
                '밥',
                style: TextStyle(
                  color: Color(0xFFE67624),
                  fontWeight: FontWeight.bold,
                  fontSize: 20,
                ),
              ),
              Text(
                '한끼',
                style: TextStyle(color: Color(0xFFE67624), fontSize: 20),
              ),
            ],
          ),
          // 알림 아이콘
          IconButton(
            icon: Icon(Icons.notifications_outlined, size: 24),
            padding: EdgeInsets.zero,
            constraints: BoxConstraints(),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => NotificationScreen()),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildBanner() {
    return Container(
      margin: EdgeInsets.all(20),
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        height: 120,
        decoration: BoxDecoration(
          color: Color(0xFFFFF4E6),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Stack(
          children: [
            Row(
              children: [
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(10),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          '매주 목요일 20시',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w400,
                            height: 1,
                            letterSpacing: -0.0025,
                            color: Color(0xFF616161),
                          ),
                        ),
                        SizedBox(height: 10),
                        Text(
                          '새로운 매칭 OPEN!',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w600,
                            height: 1,
                            letterSpacing: -0.0025,
                            color: Color(0xFF262627),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                Container(
                  width: 100,
                  height: 100,
                  padding: EdgeInsets.all(10),
                  child: Image.asset('assets/images/success.png'),
                ),
              ],
            ),
            Positioned(
              right: 0,
              bottom: 0,
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: Color(0xFF757575).withOpacity(0.7),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Text(
                  '1/3',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w400,
                    height: 1,
                    letterSpacing: -0.0025,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNoMatchSection() {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '이번주 매칭',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w600,
              height: 30 / 20,
              letterSpacing: -0.005,
              color: Color(0xFF262627),
            ),
          ),
          SizedBox(height: 20),
          Container(
            width: double.infinity,
            padding: EdgeInsets.symmetric(horizontal: 30, vertical: 20),
            decoration: BoxDecoration(
              border: Border.all(color: Color(0xFFE0E0E0)),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Text(
              '예정된 매칭이 없습니다. 😅\n매칭을 원하시면 아래 버튼을 클릭해주세요!',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w400,
                height: 20 / 14,
                letterSpacing: -0.0025,
                color: Color(0xFF262627),
              ),
            ),
          ),
          SizedBox(height: 32),
          TextButton(
            onPressed: () {},
            style: TextButton.styleFrom(
              backgroundColor: Color(0xFFE67624),
              padding: EdgeInsets.symmetric(horizontal: 24, vertical: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              minimumSize: Size(double.infinity, 58),
            ),
            child: Text(
              '모임 신청',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                height: 1,
                letterSpacing: -0.0025,
                color: Colors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
