import 'package:babhankki_app/core/constants/api_constants.dart';
import 'package:babhankki_app/core/module/network/http_client.dart';
import 'package:babhankki_app/core/storage/local_storage.dart';
import 'package:babhankki_app/services/profile/dto/profile_request.dart';
import 'package:babhankki_app/services/profile/dto/profile_response.dart';
import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'dart:developer' as developer;
import 'dart:io';
import 'package:http_parser/http_parser.dart';
import 'package:path/path.dart' as path;

final profileServiceProvider = Provider<ProfileService>((ref) {
  return ProfileService(client: ref.watch(httpClientProvider));
});

class ProfileService {
  final Dio _clientProvider;

  ProfileService({required Dio client}) : _clientProvider = client;

  Future<void> createProfile(ProfileRequest request) async {
    try {
      print('프로필 생성 요청: ${request.toJson()}');

      final response = await _clientProvider.post(
        ApiConstants.profile,
        data: request.toJson(),
      );

      print('프로필 생성 응답: ${response.statusCode} - 데이터: ${response.data}');

      if (response.statusCode == 201) {
        print('프로필 생성 성공');
        return;
      } else {
        print('프로필 생성 실패: ${response.statusCode} - ${response.data}');
        throw Exception(
            'Failed to connect to server: ${response.statusMessage}');
      }
    } on DioException catch (e) {
      print(
          '프로필 생성 실패 (DioException): ${e.response?.statusCode} - ${e.response?.data}');
      // 상세 에러 정보 출력
      if (e.response != null) {
        print('에러 응답 데이터: ${e.response!.data}');
        print('에러 응답 헤더: ${e.response!.headers}');
      }
      throw Exception('Failed to connect to server: $e');
    } catch (e) {
      print('프로필 생성 실패 (기타 오류): $e');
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
          developer.log('프로필 조회 응답: ${response.data}', name: 'ProfileService');
          return ProfileResponse.fromJson(response.data);
        } else {
          final errorMessage =
              'Failed to connect to server: ${response.statusMessage}';
          print('프로필 조회 실패: $errorMessage');

          // 로컬 스토리지 초기화
          final localStorage = await LocalStorage.getInstance();
          await localStorage.handleProfileFetchFailure(errorMessage);

          throw Exception(errorMessage);
        }
      } on DioException catch (e) {
        final errorMessage =
            '프로필 가져오기 실패: ${e.response?.statusCode} - ${e.response?.data}';
        print(errorMessage);

        // 로컬 스토리지 초기화
        final localStorage = await LocalStorage.getInstance();
        await localStorage.handleProfileFetchFailure(errorMessage);

        // 404 Not Found는 null 반환
        if (e.response?.statusCode == 404) {
          return null;
        }

        throw Exception('Failed to connect to server: $e');
      }
    } catch (e) {
      final errorMessage = 'Failed to connect to server: $e';
      print('프로필 조회 실패: $errorMessage');

      // 로컬 스토리지 초기화
      final localStorage = await LocalStorage.getInstance();
      await localStorage.handleProfileFetchFailure(errorMessage);

      throw Exception(errorMessage);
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

  // 프로필 이미지 업로드
  Future<String?> uploadProfileImage(File imageFile) async {
    try {
      print('프로필 이미지 업로드 시작: ${imageFile.path}');

      // 파일 이름과 확장자 추출
      final fileName = path.basename(imageFile.path);
      final extension = path.extension(imageFile.path).toLowerCase();

      // 컨텐츠 타입 설정
      String contentType;
      if (extension == '.jpg' || extension == '.jpeg') {
        contentType = 'image/jpeg';
      } else if (extension == '.png') {
        contentType = 'image/png';
      } else if (extension == '.gif') {
        contentType = 'image/gif';
      } else {
        contentType = 'application/octet-stream';
      }

      // FormData 생성
      final formData = FormData.fromMap({
        'file': await MultipartFile.fromFile(
          imageFile.path,
          filename: fileName,
          contentType: MediaType.parse(contentType),
        ),
      });

      // 이미지 업로드 요청
      final response = await _clientProvider.post(
        ApiConstants.fileUpload,
        data: formData,
      );

      if (response.statusCode == 200) {
        print('이미지 업로드 응답: ${response.data}');

        // 응답에서 이미지 키 추출
        final presignedUrls = response.data['data']['presigned_urls'] as List;
        if (presignedUrls.isNotEmpty) {
          final imageId = presignedUrls[0]['id'];
          final imageUrl = presignedUrls[0]['url'];

          // URL에서 이미지 키 추출
          final uri = Uri.parse(imageUrl);
          final pathSegments = uri.path.split('/');
          final imageKey = pathSegments.last;

          print('이미지 키: $imageKey');
          return imageKey;
        }

        return null;
      } else {
        print('이미지 업로드 실패: ${response.statusCode} - ${response.data}');
        throw Exception('Failed to upload image: ${response.statusMessage}');
      }
    } on DioException catch (e) {
      print(
          '이미지 업로드 실패 (DioException): ${e.response?.statusCode} - ${e.response?.data}');
      throw Exception('Failed to upload image: $e');
    } catch (e) {
      print('이미지 업로드 실패 (기타 오류): $e');
      throw Exception('Failed to upload image: $e');
    }
  }

  // 프로필 업데이트
  Future<void> updateProfile({
    required String nickname,
    required String mbti,
    String? proofKey,
    required String regions,
  }) async {
    try {
      print('프로필 업데이트 요청');

      final data = {
        'nickname': nickname,
        'mbti': mbti,
        'regions': regions,
      };

      if (proofKey != null) {
        data['proof_key'] = proofKey;
      }

      final response = await _clientProvider.put(
        ApiConstants.profile,
        data: data,
      );

      if (response.statusCode == 200) {
        print('프로필 업데이트 성공: ${response.data}');
        return;
      } else {
        print('프로필 업데이트 실패: ${response.statusCode} - ${response.data}');
        throw Exception('Failed to update profile: ${response.statusMessage}');
      }
    } on DioException catch (e) {
      print(
          '프로필 업데이트 실패 (DioException): ${e.response?.statusCode} - ${e.response?.data}');
      throw Exception('Failed to update profile: $e');
    } catch (e) {
      print('프로필 업데이트 실패 (기타 오류): $e');
      throw Exception('Failed to update profile: $e');
    }
  }
}
