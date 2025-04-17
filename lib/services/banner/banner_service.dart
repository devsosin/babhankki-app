import 'package:babhankki_app/core/module/network/http_client.dart';
import 'package:babhankki_app/services/banner/dto/banner_response.dart';
import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final bannerServiceProvider = Provider<BannerService>((ref) {
  return BannerService(client: ref.watch(httpClientProvider));
});

class BannerService {
  final Dio _clientProvider;

  BannerService({required Dio client}) : _clientProvider = client;

  Future<BannerResponse?> getBanner() async {
    try {
      final response = await _clientProvider.get('/banner?is_active=true');

      // print('🔄 배너 응답 : ${response.data}');

      if (response.statusCode == 200) {
        return BannerResponse.fromJson(response.data);
      } else {
        throw Exception(
            'Failed to connect to server: ${response.statusMessage}');
      }
    } catch (e) {
      throw Exception('Failed to connect to server: $e');
    }
  }
}
