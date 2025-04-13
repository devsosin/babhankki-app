import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';
import '../components/custom_bottom_bar.dart';
import './meeting_screen.dart';
import './matching_screen.dart';
import './mypage_screen.dart';

import 'dart:developer' as developer;

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;
  int _currentBannerIndex = 0;
  final PageController _bannerController = PageController();

  @override
  void initState() {
    super.initState();
    developer.log('HomeScreen - Current Index: $_currentIndex');
  }

  @override
  void dispose() {
    _bannerController.dispose();
    super.dispose();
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
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(),
            _buildBanner(),
            _buildThisWeekMatching(),
          ],
        ),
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
          onTap: (index) {
            if (index == _currentIndex) return;

            switch (index) {
              case 1:
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => MeetingScreen()),
                );
                break;
              case 2:
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => MatchingScreen()),
                );
                break;
              case 3:
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => MypageScreen()),
                );
                break;
            }
          },
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 20, vertical: 5),
      height: 40,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Image.asset('assets/icons/logo.png', height: 30),
          IconButton(
            icon: Icon(Icons.notifications_none, color: Colors.black),
            onPressed: () {},
            padding: EdgeInsets.zero,
            constraints: BoxConstraints(),
          ),
        ],
      ),
    );
  }

  Widget _buildBanner() {
    return Container(
      padding: EdgeInsets.all(20),
      height: 160,
      child: Stack(
        children: [
          Container(
            padding: EdgeInsets.symmetric(horizontal: 14, vertical: 8),
            decoration: BoxDecoration(
              color: Color(0xFFFFF4E6),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'home.banner.subtitle'.tr(),
                        style: TextStyle(
                          color: Color(0xFF616161),
                          fontSize: 12,
                          fontWeight: FontWeight.w400,
                          letterSpacing: -0.0025,
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        'home.banner.title'.tr(),
                        style: TextStyle(
                          color: Color(0xFF262627),
                          fontSize: 20,
                          fontWeight: FontWeight.w600,
                          letterSpacing: -0.0025,
                        ),
                      ),
                    ],
                  ),
                ),
                Image.asset('assets/images/success.png', width: 80, height: 80),
              ],
            ),
          ),
          Positioned(
            right: 10,
            top: 10,
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: Color(0xB2757575),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Text(
                'home.banner.pageIndicator'.tr(args: ['1', '3']),
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 12,
                  fontWeight: FontWeight.w400,
                  letterSpacing: -0.0025,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildThisWeekMatching() {
    return Container(
      padding: EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'home.thisWeek.title'.tr(),
            style: TextStyle(
              color: Color(0xFF262627),
              fontSize: 20,
              fontWeight: FontWeight.w400,
              letterSpacing: -0.005,
            ),
          ),
          SizedBox(height: 20),
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: Image.asset(
              'assets/images/restaurant.png',
              width: double.infinity,
              height: 250,
              fit: BoxFit.cover,
            ),
          ),
          SizedBox(height: 10),
          Row(
            children: [
              Text(
                'home.thisWeek.restaurant'.tr(),
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  letterSpacing: -0.0025,
                ),
              ),
              SizedBox(width: 10),
              Text(
                'home.thisWeek.category'.tr(),
                style: TextStyle(
                  color: Color(0xFF757575),
                  fontSize: 12,
                  fontWeight: FontWeight.w400,
                  letterSpacing: -0.0025,
                ),
              ),
              Spacer(),
              Text(
                'home.thisWeek.time'.tr(args: ['4/12', '목', '20']),
                style: TextStyle(
                  color: Color(0xFFE67624),
                  fontSize: 12,
                  fontWeight: FontWeight.w400,
                  letterSpacing: -0.0025,
                ),
              ),
            ],
          ),
          SizedBox(height: 32),
          Container(
            width: double.infinity,
            height: 58,
            decoration: BoxDecoration(
              color: Color(0xFF262627),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Center(
              child: Text(
                'home.thisWeek.chatButton'.tr(),
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  letterSpacing: -0.005,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
