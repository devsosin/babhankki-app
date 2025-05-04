import 'package:babhankki_app/core/constants/api_constants.dart';
import 'package:babhankki_app/core/module/network/http_client.dart';
import 'package:babhankki_app/services/profile/dto/profile_request.dart';
import 'package:babhankki_app/services/profile/dto/profile_response.dart';
import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final profileServiceProvider = Provider<ProfileService>((ref) {
  return ProfileService(client: ref.watch(httpClientProvider));
});

class ProfileService {
  final Dio _clientProvider;

  ProfileService({required Dio client}) : _clientProvider = client;

  Future<void> createProfile(ProfileRequest request) async {
    try {
      final response = await _clientProvider.post(
        ApiConstants.profile,
        data: request.toJson(),
      );

      if (response.statusCode == 201) {
        return;
      } else {
        throw Exception(
            'Failed to connect to server: ${response.statusMessage}');
      }
    } catch (e) {
      throw Exception('Failed to connect to server: $e');
    }
  }

  Future<ProfileResponse?> getProfile() async {
    try {
      try {
        final response = await _clientProvider.get(
          ApiConstants.profile,
        );

        if (response.statusCode == 200) {
          // 프로필 조회 체크
          return ProfileResponse.fromJson(response.data['data']);
        } else {
          throw Exception(
              'Failed to connect to server: ${response.statusMessage}');
        }
      } on DioException catch (e) {
        print('프로필 가져오기 실패: ${e.response?.statusCode}');
        // null
        if (e.response?.statusCode == 404) {
          return null;
        }
      }
    } catch (e) {
      throw Exception('Failed to connect to server: $e');
    }
  }

  Future<bool> checkNickname(String nickname) async {
    try {
      final response = await _clientProvider.get(
        '/profile/check?nickname=$nickname',
      );

      if (response.statusCode == 200) {
        return true;
      } else {
        throw Exception(
            'Failed to connect to server: ${response.statusMessage}');
      }
    } on DioException catch (e) {
      if (e.response?.statusCode == 400) {
        // 중복 닉네임 Duplicated
        return false;
      }
      throw Exception('Failed to connect to server: $e');
    }
  }
}
