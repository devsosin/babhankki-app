import 'package:babhankki_app/core/constants/api_constants.dart';
import 'package:babhankki_app/core/providers/app_settings_provider.dart';
import 'package:babhankki_app/core/storage/local_storage.dart';
import 'package:babhankki_app/main.dart';
import 'package:babhankki_app/services/profile/dto/profile_response.dart';
import 'package:babhankki_app/services/profile/profile_service.dart';
import 'package:babhankki_app/services/social/social_auth_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../components/custom_bottom_bar.dart';
import '../components/custom_toggle_switch.dart';
import 'dart:developer' as developer;
import './profile_edit_screen.dart';
import '../models/profile/profile.dart';

class MypageScreen extends ConsumerStatefulWidget {
  @override
  ConsumerState<MypageScreen> createState() => _MypageScreenState();
}

class _MypageScreenState extends ConsumerState<MypageScreen> {
  int _currentIndex = 3;
  late ProfileService _profileService;
  final SocialAuthService _socialAuthService = SocialAuthService();
  Profile? _profile;
  bool _isLoading = true;
  bool _isLoggingOut = false;
  LocalStorage? _localStorage;

  // 설정 상태 변수들은 이제 Riverpod에서 관리하므로 여기서 선언하지 않음
  // bool _isEnglish = false;
  // bool _isDarkMode = false;
  bool _isPushEnabled = false;
  bool _isSmsEnabled = false;
  bool _isEmailEnabled = false;

  @override
  void initState() {
    super.initState();
    print('MypageScreen - Current Index: $_currentIndex');
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _profileService = ref.read(profileServiceProvider);
      _initializeLocalStorage();
      _loadProfile();
    });
  }

  Future<void> _initializeLocalStorage() async {
    _localStorage = await LocalStorage.getInstance();
  }

  Future<void> _loadProfile() async {
    try {
      final profile = await _profileService.getProfile();
      print('받은 프로필 데이터: $profile');
      if (profile != null) {
        print('프로필 데이터 내용: ${profile.data.toString()}');
        print('프로필 이미지 키 존재 여부: ${profile.data.proofKey != null}');
        if (profile.data.proofKey != null) {
          print('프로필 이미지 키: ${profile.data.proofKey}');
        } else {
          print('프로필 이미지 키가 null입니다');
        }
      }

      setState(() {
        _profile = profile?.toProfile();
        if (_profile != null) {
          print('변환된 프로필 객체: $_profile');
          print('변환된 프로필 이미지 키: ${_profile!.proofKey}');
        }
        _isLoading = false;
      });
    } catch (e) {
      print('프로필 로드 실패: $e');
      setState(() {
        _isLoading = false;
      });
    }
  }

  Future<void> _handleLogout() async {
    if (_isLoggingOut) return;

    try {
      setState(() {
        _isLoggingOut = true;
      });

      // 로그인 타입 확인
      final loginType = _localStorage?.getString(LocalStorage.KEY_LOGIN_TYPE);

      // 소셜 로그인 로그아웃 처리
      if (loginType == 'kakao') {
        try {
          await _socialAuthService.signOutFromKakao();
          print('카카오 로그아웃 성공');
        } catch (e) {
          print('카카오 로그아웃 실패: $e');
        }
      } else if (loginType == 'naver') {
        try {
          await _socialAuthService.signOutFromNaver();
          print('네이버 로그아웃 성공');
        } catch (e) {
          print('네이버 로그아웃 실패: $e');
        }
      }

      // 로컬 스토리지 로그인 정보 삭제
      if (_localStorage != null) {
        await _localStorage!.clearLoginInfo();
        print('로컬 스토리지 로그인 정보 삭제 성공');
      }

      // 로그인 화면으로 이동
      if (mounted) {
        context.go('/login');
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text('로그아웃 되었습니다.')));
      }
    } catch (e) {
      print('로그아웃 실패: $e');
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('로그아웃 실패: $e')));
      }
    } finally {
      if (mounted) {
        setState(() {
          _isLoggingOut = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    // Riverpod에서 앱 설정 상태 읽기
    final appSettings = ref.watch(appSettingsProvider);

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
                padding: EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  children: [
                    // 상단 프로필 섹션
                    _buildProfileSection(),
                    SizedBox(height: 20),

                    // 아이콘 메뉴 섹션 (성향 테스트, 관심사, 1:1 문의)
                    _buildIconMenuSection(),

                    // 구분선
                    Container(
                      width: 390,
                      height: 5,
                      color: Color(0xFFF5F4F5),
                      margin: EdgeInsets.symmetric(vertical: 20),
                    ),

                    // 하단 설정 섹션
                    _buildSettingsSection(),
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
        child: CustomBottomBar(currentIndex: _currentIndex),
      ),
    );
  }

  // 프로필 섹션
  Widget _buildProfileSection() {
    // 프로필 이미지 URL 로깅
    if (_profile?.proofKey != null) {
      final imageUrl = ApiConstants.getImageUrl(_profile!.proofKey);
      print('프로필 이미지 URL: $imageUrl');
    } else {
      print('프로필 이미지 키가 null이어서 기본 아이콘 표시');
    }

    return Container(
      width: 350,
      child: _isLoading
          ? Center(child: CircularProgressIndicator())
          : Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // 프로필 이미지
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.1),
                        blurRadius: 3,
                        offset: Offset(0, 1),
                      ),
                    ],
                  ),
                  child: _profile?.proofKey != null &&
                          _profile!.proofKey!.isNotEmpty
                      ? ClipOval(
                          child: Image.network(
                            ApiConstants.getImageUrl(_profile!.proofKey),
                            fit: BoxFit.cover,
                            width: 48,
                            height: 48,
                            errorBuilder: (context, error, stackTrace) {
                              print(
                                '프로필 이미지 로드 실패: ${_profile!.proofKey}, 오류: $error',
                              );
                              return Icon(
                                Icons.person,
                                size: 40,
                                color: Colors.grey,
                              );
                            },
                          ),
                        )
                      : Icon(Icons.person, size: 40, color: Colors.grey),
                ),
                SizedBox(width: 10),

                // 사용자 정보
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // 사용자 이름
                      Text(
                        _profile?.nickname ?? '사용자',
                        style: TextStyle(
                          fontFamily: 'Pretendard',
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                          height: 1.5,
                          letterSpacing: -0.0025,
                          color: Colors.black,
                        ),
                      ),

                      // MBTI와 이용권 정보
                      Row(
                        children: [
                          Text(
                            _profile?.mbti ?? 'MBTI',
                            style: TextStyle(
                              fontFamily: 'Pretendard',
                              fontSize: 14,
                              fontWeight: FontWeight.w400,
                              height: 1.43,
                              color: Color(0xFF424242),
                            ),
                          ),
                          Container(
                            margin: EdgeInsets.symmetric(horizontal: 10),
                            height: 10,
                            width: 1,
                            color: Color(0xFFE0E0E0),
                          ),
                          Text(
                            '1회 이용권',
                            style: TextStyle(
                              fontFamily: 'Pretendard',
                              fontSize: 14,
                              fontWeight: FontWeight.w400,
                              height: 1.43,
                              color: Color(0xFF424242),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                // 프로필 편집 아이콘
                GestureDetector(
                  onTap: () {
                    // 프로필 정보를 전달하여 편집 화면으로 이동
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                            ProfileEditScreen(profile: _profile),
                      ),
                    ).then((_) {
                      // 편집 화면에서 돌아오면 프로필 정보 다시 로드
                      _loadProfile();
                    });
                  },
                  child: Icon(
                    Icons.chevron_right,
                    color: Color(0xFFBDBDBD),
                    size: 16,
                  ),
                ),
              ],
            ),
    );
  }

  // 아이콘 메뉴 섹션
  Widget _buildIconMenuSection() {
    return Container(
      width: 340,
      height: 75,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _buildIconMenuItem('성향 테스트', 'assets/icons/review_kindly.png'),
          _buildIconMenuItem('관심사', 'assets/icons/review_sightseeing.png'),
          _buildIconMenuItem('1:1 문의', 'assets/icons/review_management.png'),
        ],
      ),
    );
  }

  // 아이콘 메뉴 아이템
  Widget _buildIconMenuItem(String title, String iconPath) {
    return Container(
      width: 110.67,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(36),
              color: Colors.white,
            ),
            child: Center(
              child: Image.asset(
                iconPath,
                width: 28,
                height: 28,
                errorBuilder: (context, error, stackTrace) =>
                    Icon(Icons.help_outline, size: 28, color: Colors.grey),
              ),
            ),
          ),
          SizedBox(height: 4),
          Text(
            title,
            style: TextStyle(
              fontFamily: 'Pretendard',
              fontSize: 12,
              fontWeight: FontWeight.w400,
              height: 1.5,
              color: Color(0xFF262627),
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  // 설정 섹션
  Widget _buildSettingsSection() {
    // Riverpod에서 앱 설정 상태 읽기
    final appSettings = ref.watch(appSettingsProvider);
    final appSettingsNotifier = ref.read(appSettingsProvider.notifier);

    return Container(
      width: 350,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 화면 설정
          Text(
            '화면',
            style: TextStyle(
              fontFamily: 'Pretendard',
              fontSize: 16,
              fontWeight: FontWeight.w500,
              height: 1.5,
              color: Color(0xFF262627),
            ),
          ),
          SizedBox(height: 10),
          _buildToggleItem('ㄴ 영어로 표시', appSettings.isEnglish, (value) async {
            await appSettingsNotifier.setEnglish(value);
            // 언어 설정 변경 로그
            print('언어 설정 변경: ${value ? "영어" : "한글"} (isEnglish: $value)');
          }),
          _buildToggleItem('ㄴ 다크 모드', appSettings.isDarkMode, (value) async {
            await appSettingsNotifier.setDarkMode(value);
            // 테마 설정 변경 로그
            print('테마 설정 변경: ${value ? "다크모드" : "라이트모드"} (isDarkMode: $value)');
            // 앱 상태 강제 갱신
          }),
          SizedBox(height: 20),

          // 알림 설정
          Text(
            '알림',
            style: TextStyle(
              fontFamily: 'Pretendard',
              fontSize: 16,
              fontWeight: FontWeight.w500,
              height: 1.5,
              color: Color(0xFF262627),
            ),
          ),
          SizedBox(height: 10),
          _buildToggleItem('ㄴ 마케팅 푸시 동의', _isPushEnabled, (value) {
            setState(() => _isPushEnabled = value);
          }),
          _buildToggleItem('ㄴ 마케팅 문자 수신 동의', _isSmsEnabled, (value) {
            setState(() => _isSmsEnabled = value);
          }),
          _buildToggleItem('ㄴ 마케팅 이메일 수신 동의', _isEmailEnabled, (value) {
            setState(() => _isEmailEnabled = value);
          }),
          SizedBox(height: 20),

          // 전화번호 변경
          _buildActionItem('전화번호 변경', () {
            // 전화번호 변경 로직
          }),

          // 로그아웃
          _buildActionItem('로그아웃', _showLogoutConfirmDialog),

          // 회원탈퇴
          _buildActionItem('회원탈퇴', _showWithdrawConfirmDialog),

          // 현재 버전
          Container(
            width: 350,
            height: 44,
            padding: EdgeInsets.symmetric(vertical: 10),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  '현재 버전',
                  style: TextStyle(
                    fontFamily: 'Pretendard',
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    height: 1.5,
                    color: Colors.black,
                  ),
                ),
                Text(
                  '1.0.1',
                  style: TextStyle(
                    fontFamily: 'Pretendard',
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                    color: Color(0xFFE67624),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 20),
        ],
      ),
    );
  }

  // 토글 아이템
  Widget _buildToggleItem(String title, bool value, Function(bool) onChanged) {
    return Container(
      width: 350,
      height: 27,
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
              color: Color(0xFF424242),
            ),
          ),
          CustomToggleSwitch(
            value: value,
            onChanged: onChanged,
            activeColor: Color(0xFFE67624), // 주황색으로 변경
          ),
        ],
      ),
    );
  }

  // 액션 아이템
  Widget _buildActionItem(String title, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 350,
        height: 44,
        padding: EdgeInsets.symmetric(vertical: 10),
        child: Text(
          title,
          style: TextStyle(
            fontFamily: 'Pretendard',
            fontSize: 16,
            fontWeight: FontWeight.w500,
            height: 1.5,
            color: Colors.black,
          ),
        ),
      ),
    );
  }

  // 로그아웃 팝업 표시
  void _showLogoutConfirmDialog() {
    showDialog(
      context: context,
      builder: (context) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          child: Container(
            padding: EdgeInsets.all(24),
            width: 300,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  '로그아웃하시겠어요?',
                  style: TextStyle(
                    fontFamily: 'Pretendard',
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF262627),
                  ),
                ),
                SizedBox(height: 16),
                Text(
                  '확인 시 로그인 화면으로 이동해요.',
                  style: TextStyle(
                    fontFamily: 'Pretendard',
                    fontSize: 14,
                    color: Color(0xFF666666),
                  ),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 24),
                Row(
                  children: [
                    Expanded(
                      child: TextButton(
                        onPressed: () => Navigator.pop(context),
                        style: TextButton.styleFrom(
                          padding: EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                            side: BorderSide(color: Color(0xFFE0E0E0)),
                          ),
                          backgroundColor: Colors.white,
                        ),
                        child: Text(
                          '아니오',
                          style: TextStyle(
                            color: Color(0xFF262627),
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(width: 12),
                    Expanded(
                      child: TextButton(
                        onPressed: () {
                          Navigator.pop(context);
                          _handleLogout();
                        },
                        style: TextButton.styleFrom(
                          padding: EdgeInsets.symmetric(vertical: 16),
                          backgroundColor: Color(0xFFE67624),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                        child: Text(
                          '네',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  // 회원탈퇴 팝업 표시
  void _showWithdrawConfirmDialog() {
    showDialog(
      context: context,
      builder: (context) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          child: Container(
            padding: EdgeInsets.all(24),
            width: 300,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  '회원탈퇴하시겠어요?',
                  style: TextStyle(
                    fontFamily: 'Pretendard',
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF262627),
                  ),
                ),
                SizedBox(height: 16),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '탈퇴 시 유의사항',
                      style: TextStyle(
                        fontFamily: 'Pretendard',
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF666666),
                      ),
                    ),
                    SizedBox(height: 8),
                    RichText(
                      text: TextSpan(
                        style: TextStyle(
                          fontFamily: 'Pretendard',
                          fontSize: 12,
                          color: Color(0xFF666666),
                          height: 1.5,
                        ),
                        children: [
                          TextSpan(
                            text: '1. ',
                            style: TextStyle(fontWeight: FontWeight.w600),
                          ),
                          TextSpan(
                            text:
                                '탈퇴 시 회원정보는 OOO 개인정보처리방침에 따라 삭제 또는 격리하여 보존 조치하게 되며, 삭제된 데이터는 복구가 불가능합니다.',
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 4),
                    RichText(
                      text: TextSpan(
                        style: TextStyle(
                          fontFamily: 'Pretendard',
                          fontSize: 12,
                          color: Color(0xFF666666),
                          height: 1.5,
                        ),
                        children: [
                          TextSpan(
                            text: '2. ',
                            style: TextStyle(fontWeight: FontWeight.w600),
                          ),
                          TextSpan(
                            text: '후기는 탈퇴 후에도 삭제되지 않습니다.',
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 4),
                    RichText(
                      text: TextSpan(
                        style: TextStyle(
                          fontFamily: 'Pretendard',
                          fontSize: 12,
                          color: Color(0xFF666666),
                          height: 1.5,
                        ),
                        children: [
                          TextSpan(
                            text: '3. ',
                            style: TextStyle(fontWeight: FontWeight.w600),
                          ),
                          TextSpan(
                            text:
                                '탈퇴 처리된 계정 이메일은 재 가입 방지를 위해 30일간 보존된 후 삭제처리 됩니다.',
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 16),
                Text(
                  '위 안내사항을 모두 확인하였으며, 이에 동의합니다.',
                  style: TextStyle(
                    fontFamily: 'Pretendard',
                    fontSize: 12,
                    color: Color(0xFFE74C3C),
                  ),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 24),
                Row(
                  children: [
                    Expanded(
                      child: TextButton(
                        onPressed: () => Navigator.pop(context),
                        style: TextButton.styleFrom(
                          padding: EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                            side: BorderSide(color: Color(0xFFE0E0E0)),
                          ),
                          backgroundColor: Colors.white,
                        ),
                        child: Text(
                          '아니오',
                          style: TextStyle(
                            color: Color(0xFF262627),
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(width: 12),
                    Expanded(
                      child: TextButton(
                        onPressed: () {
                          Navigator.pop(context);
                          // 회원 탈퇴 로직 구현
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text('회원 탈퇴가 완료되었습니다.')),
                          );
                          // 로그인 화면으로 이동
                          context.go('/login');
                        },
                        style: TextButton.styleFrom(
                          padding: EdgeInsets.symmetric(vertical: 16),
                          backgroundColor: Color(0xFFE67624),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                        child: Text(
                          '네',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
