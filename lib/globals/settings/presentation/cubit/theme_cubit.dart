import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:babhankki_app/core/storage/local_storage.dart';

part 'theme_cubit.freezed.dart';

@freezed
class ThemeState with _$ThemeState {
  const factory ThemeState({
    @Default(false) bool isDarkMode,
  }) = _ThemeState;
}

class ThemeCubit extends Cubit<ThemeState> {
  final LocalStorage _storage;
  static const _themeKey = 'theme_mode';

  ThemeCubit(this._storage) : super(const ThemeState()) {
    _loadTheme();
  }

  void _loadTheme() {
    final isDarkMode = _storage.getBool(_themeKey) ?? false;
    emit(state.copyWith(isDarkMode: isDarkMode));
  }

  void toggleTheme() {
    final newIsDarkMode = !state.isDarkMode;
    _storage.setBool(_themeKey, newIsDarkMode);
    emit(state.copyWith(isDarkMode: newIsDarkMode));
  }
}
