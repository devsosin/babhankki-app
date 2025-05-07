import 'dart:io';

import 'package:android_id/android_id.dart';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final deviceInfoServiceProvider = Provider<DeviceInfoService>((ref) {
  return DeviceInfoService();
});

class DeviceInfoService {
  final _deviceInfo = DeviceInfoPlugin();
  final _androidIdPlugin = const AndroidId();

  Future<String?> getDeviceId() async {
    String? deviceId;
    if (Platform.isAndroid) {
      deviceId = await _androidIdPlugin.getId();
    } else if (Platform.isIOS) {
      final iOsDeviceInfo = await _deviceInfo.iosInfo;
      deviceId = iOsDeviceInfo.identifierForVendor;
    }

    return deviceId;
  }
}
