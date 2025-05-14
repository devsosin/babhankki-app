import 'dart:convert';

import 'package:babhankki_app/core/constants/api_constants.dart';
import 'package:babhankki_app/core/module/network/http_client.dart';
import 'package:babhankki_app/services/room/dto/secret_request.dart';
import 'package:babhankki_app/services/room/dto/secret_response.dart';
import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'dart:developer' as developer;

final secretServiceProvider = Provider<SecretService>((ref) {
  return SecretService(client: ref.watch(httpClientProvider));
});

class SecretService {
  final Dio _clientProvider;

  SecretService({required Dio client}) : _clientProvider = client;

  Future<SecretResponse> getSecret(int roomId) async {
    try {
      final response = await _clientProvider.get(
        ApiConstants.room + '/$roomId/secret',
      );

      if (response.statusCode == 200) {
        print('비밀투표 조회 성공');
        return SecretResponse.fromJson(response.data);
      } else {
        print('비밀투표 조회 실패: ${response.statusCode} - ${response.data}');
        throw Exception(
            'Failed to connect to server: ${response.statusMessage}');
      }
    } catch (e) {
      print('비밀투표 조회 실패: $e');
      throw Exception('Failed to connect to server: $e');
    }
  }

  Future<int> createSecretHeart(
      int roomId, int secretId, SecretHeartRequest request) async {
    try {
      print('비밀투표 생성 요청: $request');

      final response = await _clientProvider.post(
        ApiConstants.room + '/$roomId/secret/$secretId',
        data: request.toJson(),
      );

      if (response.statusCode == 201) {
        print('비밀투표 생성 성공');
        print('비밀투표 생성 응답: ${response.data}');
        return response.data["data"]['secret_heart_id'];
      } else {
        print('비밀투표 생성 실패: ${response.statusCode} - ${response.data}');
        throw Exception(
            'Failed to connect to server: ${response.statusMessage}');
      }
    } catch (e) {
      print('비밀투표 생성 실패: $e');
      throw Exception('Failed to connect to server: $e');
    }
  }
}
