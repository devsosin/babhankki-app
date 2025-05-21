import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter/material.dart';

// SharedPreferences 프로바이더
final sharedPreferencesProvider = Provider<SharedPreferences>((ref) {
  throw UnimplementedError('SharedPreferences가 초기화되지 않았습니다.');
});

// 앱 설정 상태 클래스
class AppSettings {
  final bool isDarkMode;
  final bool isEnglish;

  const AppSettings({
    required this.isDarkMode,
    required this.isEnglish,
  });

  AppSettings copyWith({
    bool? isDarkMode,
    bool? isEnglish,
  }) {
    return AppSettings(
      isDarkMode: isDarkMode ?? this.isDarkMode,
      isEnglish: isEnglish ?? this.isEnglish,
    );
  }
}

// 앱 설정 상태 관리 프로바이더
class AppSettingsNotifier extends StateNotifier<AppSettings> {
  final SharedPreferences _prefs;
  static const String _darkModeKey = 'isDarkMode';
  static const String _englishKey = 'isEnglish';

  AppSettingsNotifier(this._prefs)
      : super(AppSettings(
          isDarkMode: _prefs.getBool(_darkModeKey) ?? false,
          isEnglish: _prefs.getBool(_englishKey) ?? false,
        ));

  Future<void> setDarkMode(bool value) async {
    await _prefs.setBool(_darkModeKey, value);
    state = state.copyWith(isDarkMode: value);
  }

  Future<void> setEnglish(bool value) async {
    await _prefs.setBool(_englishKey, value);
    state = state.copyWith(isEnglish: value);
  }
}

// 앱 설정 프로바이더
final appSettingsProvider =
    StateNotifierProvider<AppSettingsNotifier, AppSettings>((ref) {
  final prefs = ref.watch(sharedPreferencesProvider);
  return AppSettingsNotifier(prefs);
});

// 테마 모드 프로바이더
final themeModeProvider = Provider<ThemeMode>((ref) {
  final settings = ref.watch(appSettingsProvider);
  return settings.isDarkMode ? ThemeMode.dark : ThemeMode.light;
});
