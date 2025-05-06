import 'dart:convert';
import 'dart:io';
import 'package:path_provider/path_provider.dart';

class LocalStorage {
  static LocalStorage? _instance;
  static const String _fileName = 'local_storage.json';

  // 로그인 정보 관련 상수
  static const String KEY_AUTH_TOKEN = 'authorization';
  static const String KEY_REFRESH_TOKEN = 'refresh';
  static const String KEY_LOGIN_TYPE = 'login_type';
  static const String KEY_USER_INFO = 'user_info';
  static const String KEY_IS_LOGGED_IN = 'is_logged_in';

  Map<String, dynamic> _data = {};
  File? _file;

  LocalStorage._();

  static Future<LocalStorage> getInstance() async {
    if (_instance == null) {
      _instance = LocalStorage._();
      await _instance!.initialize();
    }
    return _instance!;
  }

  Future<void> initialize() async {
    try {
      final directory = await getApplicationDocumentsDirectory();
      _file = File('${directory.path}/$_fileName');

      if (await _file!.exists()) {
        final contents = await _file!.readAsString();

        // 손상된 JSON 문자열 정규화 시도
        String normalizedContents = contents;

        // 중복된 "is_logged_in":true} 패턴 수정
        if (normalizedContents
            .contains('"is_logged_in":true}"is_logged_in":true}')) {
          normalizedContents = normalizedContents.replaceAll(
              '"is_logged_in":true}"is_logged_in":true}',
              '"is_logged_in":true}');
          print('✅ JSON 중복 패턴 수정: "is_logged_in":true}');
        }

        // 마지막 중괄호 이후 내용 제거
        final lastBraceIndex = normalizedContents.lastIndexOf('}');
        if (lastBraceIndex != -1 &&
            lastBraceIndex < normalizedContents.length - 1) {
          normalizedContents =
              normalizedContents.substring(0, lastBraceIndex + 1);
          print('✅ JSON 종료 후 추가 내용 제거');
        }

        try {
          _data = json.decode(normalizedContents);
          print('✅ 로컬 스토리지 데이터 로드 완료');

          // 데이터가 정상화되었다면 수정된 내용으로 파일 업데이트
          if (normalizedContents != contents) {
            await _file!.writeAsString(normalizedContents);
            print('✅ 정상화된 JSON 데이터 저장 완료');
          }
        } catch (jsonError) {
          print('⚠️ JSON 데이터 파싱 오류, 데이터 초기화: $jsonError');
          _data = {};
          await _file!.writeAsString('{}');
        }
      } else {
        _data = {};
        print('✅ 로컬 스토리지 파일이 없어 새로 생성합니다.');
      }
    } catch (e) {
      print('⚠️ 로컬 스토리지 초기화 오류: $e');
      // 파일 손상 시 초기화
      _data = {};
      if (_file != null && await _file!.exists()) {
        try {
          await _file!.writeAsString('{}');
          print('✅ 손상된 로컬 스토리지 초기화 완료');
        } catch (e) {
          print('⚠️ 파일 초기화 실패: $e');
        }
      }
    }
  }

  Future<void> _save() async {
    if (_file == null) return;

    try {
      await _file!.writeAsString(json.encode(_data));
    } catch (e) {
      print('⚠️ 로컬 스토리지 저장 오류: $e');
    }
  }

  Future<void> setString(String key, String value) async {
    _data[key] = value;
    await _save();
  }

  String? getString(String key) {
    return _data[key] as String?;
  }

  Future<void> setInt(String key, int value) async {
    _data[key] = value;
    await _save();
  }

  int? getInt(String key) {
    return _data[key] as int?;
  }

  Future<void> setBool(String key, bool value) async {
    _data[key] = value;
    await _save();
  }

  bool? getBool(String key) {
    return _data[key] as bool?;
  }

  Future<void> setMap(String key, Map<String, dynamic> value) async {
    _data[key] = value;
    await _save();
  }

  Map<String, dynamic>? getMap(String key) {
    final value = _data[key];
    if (value == null) return null;
    return Map<String, dynamic>.from(value);
  }

  Future<void> remove(String key) async {
    _data.remove(key);
    await _save();
  }

  Future<void> clear() async {
    _data.clear();
    await _save();
  }

  // 로그인 관련 유틸리티 함수
  Future<void> saveLoginInfo({
    required String authToken,
    required String refreshToken,
    required String loginType,
    required Map<String, dynamic> userInfo,
  }) async {
    await Future.wait([
      setString(KEY_AUTH_TOKEN, authToken),
      setString(KEY_REFRESH_TOKEN, refreshToken),
      setString(KEY_LOGIN_TYPE, loginType),
      setMap(KEY_USER_INFO, userInfo),
      setBool(KEY_IS_LOGGED_IN, true),
    ]);
  }

  Future<void> clearLoginInfo() async {
    await Future.wait([
      remove(KEY_AUTH_TOKEN),
      remove(KEY_REFRESH_TOKEN),
      remove(KEY_LOGIN_TYPE),
      remove(KEY_USER_INFO),
      remove(KEY_IS_LOGGED_IN),
    ]);
  }

  // 프로필 조회 실패 시 로컬 저장소 초기화
  Future<void> handleProfileFetchFailure(String errorMessage) async {
    // 에러 메시지가 "Not Found"인 경우 로그인 정보 초기화
    if (errorMessage.contains('Not Found')) {
      print('⚠️ 프로필을 찾을 수 없어 로그인 정보를 초기화합니다.');
      await clearLoginInfo();
      return;
    }

    // 서버 연결 실패 시에도 로그인 정보 초기화
    if (errorMessage.contains('Failed to connect to server')) {
      print('⚠️ 서버 연결 실패로 로그인 정보를 초기화합니다.');
      await clearLoginInfo();
      return;
    }

    // 기타 오류 발생 시 로그만 기록
    print('⚠️ 프로필 조회 실패: $errorMessage (로그인 상태 유지)');
  }

  bool isLoggedIn() {
    return getBool(KEY_IS_LOGGED_IN) ?? false;
  }

  Map<String, String> getAuthHeaders() {
    final token = getString(KEY_AUTH_TOKEN);
    if (token == null) return {};
    return {'Authorization': token};
  }
}
