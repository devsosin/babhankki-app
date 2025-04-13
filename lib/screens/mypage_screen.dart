import 'package:flutter/material.dart';
import '../components/custom_bottom_bar.dart';
import 'dart:developer' as developer;
import './home_screen.dart';
import './meeting_screen.dart';
import './matching_screen.dart';
import './profile_edit_screen.dart';
import 'package:easy_localization/easy_localization.dart';
import '../services/auth_service.dart';
import '../core/models/profile.dart';

class MypageScreen extends StatefulWidget {
  @override
  State<MypageScreen> createState() => _MypageScreenState();
}

class _MypageScreenState extends State<MypageScreen> {
  int _currentIndex = 3;
  final AuthService _authService = AuthService();
  Profile? _profile;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    developer.log('MypageScreen - Current Index: $_currentIndex');
    _loadProfile();
  }

  Future<void> _loadProfile() async {
    try {
      // TODO: 실제 accessToken을 저장소에서 가져와야 합니다
      const accessToken = 'your_access_token';
      final profile = await _authService.getProfile(accessToken);
      setState(() {
        _profile = profile;
        _isLoading = false;
      });
    } catch (e) {
      developer.log('프로필 로드 실패: $e');
      setState(() {
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Stack(
          children: [
            // 상단 헤더
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      '마이페이지',
                      style: TextStyle(
                        fontFamily: 'Pretendard',
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        letterSpacing: -0.25,
                        color: Colors.black,
                      ),
                    ),
                    IconButton(
                      icon: Icon(Icons.settings, color: Color(0xFF262627)),
                      onPressed: () {},
                    ),
                  ],
                ),
              ),
            ),
            // 메인 컨텐츠
            Positioned(
              top: 100,
              left: 0,
              right: 0,
              child: Container(
                height: 619,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 20),
                      child: Column(
                        children: [
                          // 프로필 섹션
                          Container(
                            width: 350,
                            height: 64,
                            child: _isLoading
                                ? Center(child: CircularProgressIndicator())
                                : Row(
                                    children: [
                                      Container(
                                        width: 64,
                                        height: 64,
                                        padding: EdgeInsets.all(5),
                                        decoration: BoxDecoration(
                                          color: Colors.white,
                                          shape: BoxShape.circle,
                                        ),
                                        child: _profile?.imageKey != null
                                            ? Image.network(
                                                'https://your-image-url.com/${_profile!.imageKey}',
                                                fit: BoxFit.cover,
                                                errorBuilder: (context, error,
                                                        stackTrace) =>
                                                    Icon(Icons.person,
                                                        size: 54,
                                                        color: Colors.grey),
                                              )
                                            : Icon(Icons.person,
                                                size: 54, color: Colors.grey),
                                      ),
                                      Expanded(
                                        child: Container(
                                          padding: EdgeInsets.symmetric(
                                              horizontal: 8),
                                          child: Column(
                                            mainAxisAlignment:
                                                MainAxisAlignment.center,
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Row(
                                                children: [
                                                  Text(
                                                    '최재진', // TODO: 실제 사용자 이름으로 변경
                                                    style: TextStyle(
                                                      fontFamily: 'Pretendard',
                                                      fontSize: 16,
                                                      fontWeight:
                                                          FontWeight.w700,
                                                      height: 1.5,
                                                      letterSpacing: -0.0025,
                                                      color: Colors.black,
                                                    ),
                                                  ),
                                                  SizedBox(width: 5),
                                                  Transform.scale(
                                                    scaleX: -1,
                                                    child: GestureDetector(
                                                      onTap: () {
                                                        Navigator.push(
                                                          context,
                                                          MaterialPageRoute(
                                                            builder: (context) =>
                                                                ProfileEditScreen(),
                                                          ),
                                                        );
                                                      },
                                                      child: Icon(
                                                        Icons.chevron_left,
                                                        color:
                                                            Color(0xFFBDBDBD),
                                                        size: 16,
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                              Text(
                                                _profile?.mbti ?? 'MBTI 없음',
                                                style: TextStyle(
                                                  fontFamily: 'Pretendard',
                                                  fontSize: 14,
                                                  fontWeight: FontWeight.w400,
                                                  height: 1.43,
                                                  letterSpacing: -0.0025,
                                                  color: Color(0xFF9E9E9E),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                          ),
                          SizedBox(height: 20),
                          // 이용권 정보
                          Container(
                            width: 350,
                            padding: EdgeInsets.symmetric(
                                horizontal: 10, vertical: 16),
                            decoration: BoxDecoration(
                              border: Border.all(color: Color(0xFFE0E0E0)),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  '1회 이용권',
                                  style: TextStyle(
                                    fontFamily: 'Pretendard',
                                    fontSize: 16,
                                    fontWeight: FontWeight.w700,
                                    height: 1.5,
                                    letterSpacing: -0.0025,
                                    color: Color(0xFF262627),
                                  ),
                                ),
                                Text(
                                  '잔여 매칭 1회',
                                  style: TextStyle(
                                    fontFamily: 'Pretendard',
                                    fontSize: 12,
                                    fontWeight: FontWeight.w400,
                                    height: 1.5,
                                    letterSpacing: -0.0025,
                                    color: Color(0xFF9E9E9E),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          SizedBox(height: 20),
                          Container(
                            width: 390,
                            height: 3,
                            color: Color(0xFFF5F4F5),
                          ),
                          SizedBox(height: 20),
                          // 메뉴 리스트
                          Container(
                            width: 350,
                            child: Column(
                              children: [
                                _buildMenuItem('리뷰',
                                    trailing: Text(
                                      '1',
                                      style: TextStyle(
                                        color: Color(0xFFE67624),
                                        fontSize: 14,
                                        fontWeight: FontWeight.w400,
                                        height: 1.21,
                                      ),
                                    )),
                                _buildMenuItem('1:1 문의'),
                                _buildMenuItem('공지사항'),
                                _buildMenuItem('자주 묻는 질문'),
                                _buildMenuItem('개발자 응원하기'),
                                _buildMenuItem('MBTI 테스트하기'),
                                _buildMenuItem('Big-Five 테스트하기'),
                                _buildMenuItem('현재 버전',
                                    trailing: Text(
                                      '1.0.1',
                                      style: TextStyle(
                                        color: Color(0xFFE67624),
                                        fontSize: 14,
                                        fontWeight: FontWeight.w400,
                                        height: 1.21,
                                      ),
                                    )),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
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
              case 0:
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => HomeScreen()),
                );
                break;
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
            }

            setState(() {
              _currentIndex = index;
              developer.log(
                  'MypageScreen - Current Index changed to: $_currentIndex');
            });
          },
        ),
      ),
    );
  }

  Widget _buildMenuItem(String title, {Widget? trailing}) {
    return Container(
      height: 37,
      padding: EdgeInsets.symmetric(vertical: 5),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: TextStyle(
              fontFamily: 'Pretendard',
              fontSize: 14,
              fontWeight: FontWeight.w400,
              height: 1.21,
              color: Colors.black,
            ),
          ),
          trailing ??
              Icon(
                Icons.chevron_right,
                color: Color(0xFFBDBDBD),
                size: 16,
              ),
        ],
      ),
    );
  }
}
