import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';

class AppLocale {
  static const supportedLocales = [
    Locale('ko', 'KR'),
    Locale('en', 'US'),
  ];

  static const fallbackLocale = Locale('ko', 'KR');
}
