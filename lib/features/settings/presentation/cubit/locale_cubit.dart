import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:babhankki_app/core/storage/local_storage.dart';
import 'package:easy_localization/easy_localization.dart';

part 'locale_cubit.freezed.dart';

@freezed
class LocaleState with _$LocaleState {
  const factory LocaleState({
    @Default(Locale('ko', 'KR')) Locale locale,
  }) = _LocaleState;
}

class LocaleCubit extends Cubit<LocaleState> {
  final LocalStorage _storage;
  static const _localeKey = 'locale';

  LocaleCubit(this._storage) : super(const LocaleState()) {
    _loadLocale();
  }

  void _loadLocale() {
    final localeString = _storage.getString(_localeKey);
    if (localeString != null) {
      final parts = localeString.split('_');
      if (parts.length == 2) {
        emit(state.copyWith(
          locale: Locale(parts[0], parts[1]),
        ));
      }
    }
  }

  void changeLocale(Locale locale) {
    _storage.setString(
        _localeKey, '${locale.languageCode}_${locale.countryCode}');
    emit(state.copyWith(locale: locale));
  }
}
