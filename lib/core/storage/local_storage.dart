import 'dart:convert';
import 'dart:io';
import 'package:path_provider/path_provider.dart';
import 'package:flutter/foundation.dart';

class LocalStorage {
  static LocalStorage? _instance;
  static const String _fileName = 'local_storage.json';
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
    final directory = await getApplicationDocumentsDirectory();
    _file = File('${directory.path}/$_fileName');

    if (await _file!.exists()) {
      final contents = await _file!.readAsString();
      _data = json.decode(contents);
    }
  }

  Future<void> _save() async {
    if (_file == null) return;
    await _file!.writeAsString(json.encode(_data));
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

  Future<void> remove(String key) async {
    _data.remove(key);
    await _save();
  }

  Future<void> clear() async {
    _data.clear();
    await _save();
  }
}
