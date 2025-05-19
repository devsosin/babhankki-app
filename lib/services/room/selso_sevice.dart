import 'package:babhankki_app/core/constants/api_constants.dart';
import 'package:babhankki_app/core/module/network/http_client.dart';
import 'package:babhankki_app/services/room/dto/selso_request.dart';
import 'package:babhankki_app/services/room/dto/selso_response.dart';
import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'dart:developer' as developer;

final selsoServiceProvider = Provider<SelsoService>((ref) {
  return SelsoService(client: ref.watch(httpClientProvider));
});

class SelsoService {
  final Dio _clientProvider;

  SelsoService({required Dio client}) : _clientProvider = client;

  Future<int> createSelso(int roomId, SelsoRequest request) async {
    try {
      final response = await _clientProvider.post(
        ApiConstants.room + '/$roomId/selso',
        data: request.toJson(),
      );

      if (response.statusCode == 201) {
        print('자기소개 퀴즈 생성 성공');
        return response.data['data']['selso_quiz_id'];
      } else {
        print('자기소개 퀴즈 생성 실패: ${response.statusCode} - ${response.data}');
        throw Exception(
            'Failed to connect to server: ${response.statusMessage}');
      }
    } catch (e) {
      print('자기소개 퀴즈 생성 실패: $e');
      throw Exception('Failed to connect to server: $e');
    }
  }

  Future<SelsoResponse> getSelso(int roomId, int userId) async {
    try {
      print('자기소개 퀴즈 조회 요청: $roomId, $userId');

      final response = await _clientProvider.get(
        ApiConstants.room + '/$roomId/selso/user/$userId',
      );

      print('자기소개 퀴즈 조회 응답: ${response.statusCode} - 데이터: ${response.data}');

      if (response.statusCode == 200) {
        print('자기소개 퀴즈 조회 성공');
        return SelsoResponse.fromJson(response.data);
      } else {
        print('자기소개 퀴즈 조회 실패: ${response.statusCode} - ${response.data}');
        throw Exception(
            'Failed to connect to server: ${response.statusMessage}');
      }
    } on DioException catch (e) {
      print(
          '자기소개 퀴즈 조회 실패 (DioException): ${e.response?.statusCode} - ${e.response?.data}');
      // 상세 에러 정보 출력
      if (e.response != null) {
        print('에러 응답 데이터: ${e.response!.data}');
        print('에러 응답 헤더: ${e.response!.headers}');
      }
      throw Exception('Failed to connect to server: $e');
    } catch (e) {
      print('자기소개 퀴즈 조회 실패 (기타 오류): $e');
      throw Exception('Failed to connect to server: $e');
    }
  }

  Future<int> createAnswer(int roomId, int quizId, String answer) async {
    try {
      print('자기소개 퀴즈 답변 생성 요청: $roomId, $quizId, $answer');
      final response = await _clientProvider.post(
        ApiConstants.room + '/$roomId/selso/$quizId/vote',
        data: {
          'answer': answer,
        },
      );

      if (response.statusCode == 201) {
        print('자기소개 퀴즈 답변 성공');
        return response.data['selso_vote_id'];
      } else {
        print('자기소개 퀴즈 답변 실패: ${response.statusCode} - ${response.data}');
        throw Exception(
            'Failed to connect to server: ${response.statusMessage}');
      }
    } catch (e) {
      print('자기소개 퀴즈 답변 실패: $e');
      throw Exception('Failed to connect to server: $e');
    }
  }

  Future<SelsoAnswerResponse> getAnswer(int roomId, int quizId) async {
    try {
      final response = await _clientProvider.get(
        ApiConstants.room + '/$roomId/selso/$quizId/vote',
      );

      if (response.statusCode == 200) {
        print('자기소개 퀴즈 답변 조회 성공');
        return SelsoAnswerResponse.fromJson(response.data);
      } else {
        print('자기소개 퀴즈 답변 조회 실패: ${response.statusCode} - ${response.data}');
        throw Exception(
            'Failed to connect to server: ${response.statusMessage}');
      }
    } catch (e) {
      print('자기소개 퀴즈 답변 조회 실패: $e');
      throw Exception('Failed to connect to server: $e');
    }
  }

  Future<void> updateSelso(int roomId, int quizId) async {
    try {
      final response = await _clientProvider.put(
        ApiConstants.room + '/$roomId/selso/$quizId',
      );

      if (response.statusCode == 200) {
        print('자기소개 퀴즈 수정 성공');
      } else {
        print('자기소개 퀴즈 수정 실패: ${response.statusCode} - ${response.data}');
        throw Exception(
            'Failed to connect to server: ${response.statusMessage}');
      }
    } catch (e) {
      if (e is DioException) {
        print('자기소개 퀴즈 수정 실패: ${e.response?.statusCode} - ${e.response?.data}');
      } else {
        print('자기소개 퀴즈 수정 실패: $e');
      }
      throw Exception('Failed to connect to server: $e');
    }
  }
}
