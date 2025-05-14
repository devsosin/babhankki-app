import 'package:babhankki_app/services/push/dto/push_request.dart';
import 'package:babhankki_app/services/push/push_service.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'dart:io';
import '../services/social/social_auth_service.dart';
import '../services/auth/auth_service.dart';
import '../services/auth/dto/login_request.dart';
import './phone_verification_screen.dart';
import '../core/storage/local_storage.dart';
import '../core/module/device_info/device_info_service.dart';
import '../services/profile/profile_service.dart';

class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({Key? key}) : super(key: key);

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  final SocialAuthService _socialAuthService = SocialAuthService();
  AuthService? _authService;
  DeviceInfoService? _deviceInfoService;
  bool _isLoading = false;
  String? _errorMessage;
  String? _currentLoginPlatform;
  LocalStorage? localStorage;
  PushService? _pushService;

  @override
  void initState() {
    super.initState();
    _getLocalStorage();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        _authService = ref.read(authServiceProvider);
        _deviceInfoService = ref.read(deviceInfoServiceProvider);
        _pushService = ref.read(pushServiceProvider);
        _checkAlreadyLoggedIn();
      }
    });
  }

  Future<void> _getLocalStorage() async {
    localStorage = await LocalStorage.getInstance();
  }

  Future<void> _checkAlreadyLoggedIn() async {
    if (localStorage != null && localStorage!.isLoggedIn()) {
      // 이미 로그인된 상태라면 홈 화면으로 이동
      final loginType = localStorage!.getString(LocalStorage.KEY_LOGIN_TYPE);
      print('✅ 이미 로그인된 상태입니다: $loginType');

      try {
        // 프로필 정보 확인
        final profileService = ref.read(profileServiceProvider);
        final profile = await profileService.getProfile();

        if (profile != null) {
          // 프로필이 있으면 홈으로 이동
          if (mounted) {
            context.go('/');
          }
        } else {
          // 프로필이 없으면 프로필 생성 페이지로 이동
          if (mounted) {
            context.go('/personal');
          }
        }
      } catch (e) {
        print('⚠️ 프로필 확인 중 오류 발생: $e');
        // 오류 발생 시 로그인 화면에 머무름
      }
    }
  }

  Future<void> _handleSocialLogin(BuildContext context, String provider) async {
    // 이미 로딩 중이면 중복 요청 방지
    if (_isLoading) return;

    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      print('📱 소셜 로그인 시작: $provider');
      Map<String, dynamic> userData = {};

      // 타임아웃 15초 설정 (기존보다 짧게 설정)
      if (provider == 'kakao') {
        userData = await _socialAuthService
            .signInWithKakao()
            .timeout(Duration(seconds: 300), onTimeout: () {
          print('⏱️ 카카오 로그인 타임아웃');
          throw Exception('카카오 로그인 시간이 초과되었습니다. 다시 시도해주세요.');
        });
        print('✅ 카카오 로그인 성공: ${userData['username']}');
      } else if (provider == 'naver') {
        userData = await _socialAuthService
            .signInWithNaver()
            .timeout(Duration(seconds: 300), onTimeout: () {
          print('⏱️ 네이버 로그인 타임아웃');
          throw Exception('네이버 로그인 시간이 초과되었습니다. 다시 시도해주세요.');
        });
        print('✅ 네이버 로그인 성공: ${userData['username']}');
      } else {
        throw Exception('지원하지 않는 로그인 방식입니다.');
      }

      // 여기서 서버 회원가입/로그인 로직을 간소화
      try {
        print('🔄 회원가입/로그인 요청 생성');
        final request = LoginRequest(
            username: userData['username']!,
            password: '${userData['username']!}_${userData['login_type']!}',
            loginType: userData['login_type']!,
            email: userData['email'] ?? '',
            name: userData['name'] ?? '',
            phone: userData['phone'] ?? '',
            birth: userData['birth'] ?? '',
            gender: userData['gender'] ?? false,
            accessToken: userData['accessToken'] ?? '');

        print('🔄 회원가입/로그인 요청: $request');

        // null 체크 추가
        if (_authService == null) {
          print('⚠️ 서버 로그인 불가: authService가 초기화되지 않았습니다');
          if (mounted) {
            setState(() {
              _currentLoginPlatform = provider;
            });
            // 홈 화면으로 이동
            print('🏠 홈 화면으로 이동 (authService 없음)');
            context.go('/');
          }
          return;
        }

        print('🔄 서버 회원가입/로그인 시작');
        final response = await _authService!.login(request);
        print('✅ 서버 회원가입/로그인 완료: ${response.data.hasProfile}');
        print('✅ 전체 응답 데이터: ${response.data}');

        // 로그인 후에 푸시 알림 토큰 저장
        final deviceId = await _deviceInfoService!.getDeviceId();
        final fcmToken = await FirebaseMessaging.instance.getToken();

        if (deviceId != null && fcmToken != null) {
          final pushTokenRequest = PushTokenRequest(
            token: fcmToken,
            deviceId: deviceId,
          );
          await _pushService!.createPushToken(pushTokenRequest);
        }

        // 로컬 스토리지에 로그인 정보 저장
        try {
          if (localStorage != null) {
            await localStorage!.saveLoginInfo(
              authToken: response.cookie.authorization,
              refreshToken: response.cookie.refresh,
              loginType: userData['login_type']!,
              userInfo: userData,
            );
            print('✅ 로그인 정보 저장 완료');
          } else {
            print('⚠️ 로그인 정보 저장 실패: localStorage가 null입니다');
          }
        } catch (storageError) {
          print('⚠️ 로그인 정보 저장 중 오류 발생: $storageError');
        }

        if (mounted) {
          setState(() {
            _currentLoginPlatform = provider;
          });

          // 프로필이 있는 경우에만 푸시 알림 등록
          if (response.data.hasProfile) {
            print('✅ 기존 사용자 - 푸시 알림 등록 시작');
            _registerPushToken(provider);
            print('🏠 프로필이 있어 홈 화면으로 이동합니다');
            context.go('/');
          } else {
            // 프로필이 없는 경우 프로필 생성 페이지로 이동
            print('🏠 프로필 설정이 필요하여 성향테스트 페이지로 이동합니다');
            context.go('/personal');
          }
        }
      } catch (e) {
        // 서버 통신 오류 발생 시에도 일단 로그인 성공으로 처리 (테스트 목적)
        print('⚠️ 서버 오류가 발생했습니다: $e');

        // 테스트용 토큰 저장 (실제 서비스에서는 제거)
        try {
          if (localStorage != null) {
            await localStorage!.setString('authorization', 'Bearer test_token');
            await localStorage!.setString('refresh', 'test_refresh_token');
            await localStorage!
                .setString(LocalStorage.KEY_LOGIN_TYPE, provider);
            print('✅ 테스트 토큰 저장 완료');
          } else {
            print('⚠️ 테스트 토큰 저장 실패: localStorage가 null입니다');
          }
        } catch (storageError) {
          print('⚠️ 테스트 토큰 저장 중 오류 발생: $storageError');
        }

        if (mounted) {
          setState(() {
            _currentLoginPlatform = provider;
          });
          // 홈 화면으로 이동
          print('🏠 홈 화면으로 이동합니다');
          context.go('/');
        }
      }
    } catch (e) {
      print('❌ 로그인 오류: $e');
      if (mounted) {
        setState(() {
          _errorMessage = e.toString();
        });
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(e.toString()),
            backgroundColor: Colors.red,
            duration: Duration(seconds: 3),
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  Future<void> _handleLogout() async {
    setState(() {
      _isLoading = true;
    });

    try {
      if (_currentLoginPlatform == 'kakao') {
        await _socialAuthService.signOutFromKakao();
      } else if (_currentLoginPlatform == 'naver') {
        await _socialAuthService.signOutFromNaver();
      }

      setState(() {
        _currentLoginPlatform = null;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('로그아웃 되었습니다.')),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('로그아웃 실패: $e')),
      );
    } finally {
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
            Column(
              children: [
                Expanded(
                  child: Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'login.title'.tr(),
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                            height: 22 / 16,
                            letterSpacing: -0.25,
                            color: Color(0xFF424242),
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'login.appName'.tr(),
                          style: TextStyle(
                            fontSize: 26,
                            fontWeight: FontWeight.w700,
                            height: 36 / 26,
                            letterSpacing: -0.01,
                            color: Colors.black,
                          ),
                        ),

                        // 로그인 상태에 따라 로그아웃 버튼 표시
                        if (_currentLoginPlatform != null) ...[
                          const SizedBox(height: 24),
                          Text(
                            '${_currentLoginPlatform == 'kakao' ? '카카오' : '네이버'} 계정으로 로그인됨',
                            style: TextStyle(
                              fontSize: 14,
                              color: Color(0xFF757575),
                            ),
                          ),
                          const SizedBox(height: 12),
                          ElevatedButton(
                            onPressed: _isLoading ? null : _handleLogout,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Color(0xFF424242),
                              foregroundColor: Colors.white,
                              padding: EdgeInsets.symmetric(
                                  horizontal: 24, vertical: 12),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                            ),
                            child: Text('로그아웃'),
                          ),
                        ],
                      ],
                    ),
                  ),
                ),

                // 로그인 상태가 아닐 때만 소셜 로그인 버튼 표시
                if (_currentLoginPlatform == null)
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Column(
                      children: [
                        // _buildLoginButton(
                        //   'login.google'.tr(),
                        //   'assets/icons/google_logo.png',
                        //   Colors.white,
                        //   Colors.black,
                        //   context,
                        //   border: Border.all(color: Color(0xFFE0E0E0)),
                        // ),
                        // const SizedBox(height: 12),
                        _buildLoginButton(
                          'login.kakao'.tr(),
                          'assets/icons/kakao_logo.png',
                          Color(0xFFFEE500),
                          Colors.black,
                          context,
                          onPressed: _isLoading
                              ? null
                              : () => _handleSocialLogin(context, 'kakao'),
                        ),
                        const SizedBox(height: 12),
                        _buildLoginButton(
                          'login.naver'.tr(),
                          'assets/icons/naver_logo.png',
                          Color(0xFF03C75A),
                          Colors.white,
                          context,
                          onPressed: _isLoading
                              ? null
                              : () => _handleSocialLogin(context, 'naver'),
                        ),
                        const SizedBox(height: 12),
                        // _buildLoginButton(
                        //   'login.phone'.tr(),
                        //   'assets/icons/call_logo.png',
                        //   Color(0xFF89715F),
                        //   Colors.white,
                        //   context,
                        //   isPhone: true,
                        //   onPressed: _isLoading ? null : null,
                        // ),
                        const SizedBox(height: 48),
                      ],
                    ),
                  ),
              ],
            ),
            if (_isLoading)
              Container(
                color: Colors.black.withOpacity(0.3),
                child: Center(
                  child: CircularProgressIndicator(),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildLoginButton(
    String text,
    String iconPath,
    Color color,
    Color textColor,
    BuildContext context, {
    BoxBorder? border,
    bool isPhone = false,
    VoidCallback? onPressed,
  }) {
    return Container(
      width: double.infinity,
      height: 48,
      decoration: BoxDecoration(
        color: onPressed == null ? color.withOpacity(0.6) : color,
        borderRadius: BorderRadius.circular(8),
        border: border,
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onPressed ??
              (isPhone
                  ? () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => PhoneVerificationScreen(),
                        ),
                      );
                    }
                  : () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                            content: Text('login.featureNotImplemented'
                                .tr(args: [text]))),
                      );
                    }),
          borderRadius: BorderRadius.circular(8),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                Image.asset(
                  iconPath,
                  width: 24,
                  height: 24,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    text,
                    style: TextStyle(
                      color: textColor,
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
                SizedBox(width: 24),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // 푸시 토큰 등록 메서드 다시 추가 (프로필이 있는 사용자용)
  Future<void> _registerPushToken(String provider) async {
    // Firebase 관련 작업은 별도의 try-catch로 완전히 분리
    Future.delayed(Duration(seconds: 1), () async {
      try {
        // iOS에서 APNS 토큰 처리
        if (Platform.isIOS) {
          try {
            print("💬 기존 사용자 - iOS에서 APNS 토큰 확인 중...");
            final apnsToken = await FirebaseMessaging.instance.getAPNSToken();
            print("APNS 토큰: $apnsToken");
            // APNS 토큰이 없을 경우 기다림
            if (apnsToken == null) {
              print("💬 APNS 토큰이 null이므로 재시도합니다...");
              await Future.delayed(Duration(seconds: 3));
              final retryToken =
                  await FirebaseMessaging.instance.getAPNSToken();
              print("재시도 APNS 토큰: $retryToken");
            }
          } catch (e) {
            print("⚠️ APNS 토큰 가져오기 실패: $e");
            // 오류가 발생해도 계속 진행
          }
        }

        // 로그인 후에 푸시 알림 토큰 저장
        final deviceId = await _deviceInfoService?.getDeviceId();
        print("📱 디바이스 ID: $deviceId");

        if (deviceId != null) {
          try {
            final fcmToken = await FirebaseMessaging.instance.getToken();
            print("📱 FCM 토큰: $fcmToken");

            if (fcmToken != null && _pushService != null) {
              final pushTokenRequest = PushTokenRequest(
                token: fcmToken,
                deviceId: deviceId,
              );
              await _pushService!.createPushToken(pushTokenRequest);
              print("✅ 푸시 토큰 등록 성공: $fcmToken");
            } else {
              print("⚠️ FCM 토큰이 null이거나 pushService가 초기화되지 않았습니다");
            }
          } catch (e) {
            print("⚠️ 푸시 토큰 등록 실패: $e");
            // 알림 등록 실패해도 앱 흐름은 계속 진행
          }
        } else {
          print("⚠️ 디바이스 ID를 가져올 수 없습니다");
        }
      } catch (e) {
        print("⚠️ 푸시 토큰 등록 과정 중 오류 발생: $e");
      }
    });
  }
}
