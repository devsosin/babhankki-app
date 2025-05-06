import 'package:babhankki_app/core/constants/api_constants.dart';
import 'package:babhankki_app/core/module/network/http_client.dart';
import 'package:babhankki_app/services/push/dto/push_request.dart';
import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'dart:developer' as developer;

final pushServiceProvider = Provider<PushService>((ref) {
  return PushService(client: ref.watch(httpClientProvider));
});

class PushService {
  final Dio _clientProvider;

  PushService({required Dio client}) : _clientProvider = client;

  Future<void> createPushToken(PushTokenRequest request) async {
    try {
      print('푸시 토큰 생성 요청: ${request.toJson()}');

      final response = await _clientProvider.post(
        ApiConstants.pushToken,
        data: request.toJson(),
      );

      print('푸시 토큰 생성 응답: ${response.statusCode} - 데이터: ${response.data}');

      if (response.statusCode == 201) {
        print('푸시 토큰 생성 성공');
        return;
      } else {
        print('푸시 토큰 생성 실패: ${response.statusCode} - ${response.data}');
        throw Exception(
            'Failed to connect to server: ${response.statusMessage}');
      }
    } on DioException catch (e) {
      print(
          '푸시 토큰 생성 실패 (DioException): ${e.response?.statusCode} - ${e.response?.data}');
      // 상세 에러 정보 출력
      if (e.response != null) {
        print('에러 응답 데이터: ${e.response!.data}');
        print('에러 응답 헤더: ${e.response!.headers}');
      }
      throw Exception('Failed to connect to server: $e');
    } catch (e) {
      print('푸시 토큰 생성 실패 (기타 오류): $e');
      throw Exception('Failed to connect to server: $e');
    }
  }
}
