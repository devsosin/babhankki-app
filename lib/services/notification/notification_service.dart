import 'package:babhankki_app/core/module/network/http_client.dart';
import 'package:babhankki_app/services/notification/dto/notification_response.dart';
import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final notificationServiceProvider = Provider<NotificationService>((ref) {
  return NotificationService(client: ref.watch(httpClientProvider));
});

class NotificationService {
  final Dio _clientProvider;

  NotificationService({required Dio client}) : _clientProvider = client;

  Future<NotificationResponse> getNotifications() async {
    final response = await _clientProvider.get('/notification');

    if (response.statusCode == 200) {
      return NotificationResponse.fromJson(response.data);
    } else {
      throw Exception('Failed to connect to server: ${response.statusMessage}');
    }
  }

  Future<void> readNotification(int id) async {
    final response = await _clientProvider.put('/notification/$id');

    if (response.statusCode == 200) {
      return;
    } else {
      throw Exception('Failed to connect to server: ${response.statusMessage}');
    }
  }
}
