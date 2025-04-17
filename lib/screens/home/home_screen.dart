import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:go_router/go_router.dart';
import '../../components/custom_bottom_bar.dart';
import 'components/banner.dart';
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(),
            const BannerWidget(),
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
            onPressed: () {
              context.push('/notification');
            },
            padding: EdgeInsets.zero,
            constraints: BoxConstraints(),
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
