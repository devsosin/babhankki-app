import 'package:babhankki_app/core/constants/api_constants.dart';
import 'package:babhankki_app/core/module/network/http_client.dart';
import 'package:babhankki_app/services/room/dto/question_response.dart';
import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'dart:developer' as developer;

final questionServiceProvider = Provider<QuestionService>((ref) {
  return QuestionService(client: ref.watch(httpClientProvider));
});

class QuestionService {
  final Dio _clientProvider;

  QuestionService({required Dio client}) : _clientProvider = client;

  Future<QuestionResponse> getQuestions(int roomId) async {
    try {
      print('한끼 주제 조회 요청: $roomId');

      final response = await _clientProvider.get(
        ApiConstants.room + '/$roomId/question',
      );

      print('한끼 주제 조회 응답: ${response.statusCode} - 데이터: ${response.data}');

      if (response.statusCode == 200) {
        print('한끼 주제 조회 성공');
        return QuestionResponse.fromJson(response.data);
      } else {
        print('한끼 주제 조회 실패: ${response.statusCode} - ${response.data}');
        throw Exception(
            'Failed to connect to server: ${response.statusMessage}');
      }
    } on DioException catch (e) {
      print(
          '한끼 주제 조회 실패 (DioException): ${e.response?.statusCode} - ${e.response?.data}');
      // 상세 에러 정보 출력
      if (e.response != null) {
        print('에러 응답 데이터: ${e.response!.data}');
        print('에러 응답 헤더: ${e.response!.headers}');
      }
      throw Exception('Failed to connect to server: $e');
    } catch (e) {
      print('한끼 주제 조회 실패 (기타 오류): $e');
      throw Exception('Failed to connect to server: $e');
    }
  }

  Future<void> createVote(int roomId, int questionId) async {
    try {
      final response = await _clientProvider.post(
        ApiConstants.room + '/$roomId/question',
        data: {
          'answer': questionId,
        },
      );
      if (response.statusCode == 201) {
        print('한끼 주제 투표 성공');
      } else {
        print('한끼 주제 투표 실패: ${response.statusCode} - ${response.data}');
        throw Exception(
            'Failed to connect to server: ${response.statusMessage}');
      }
    } on DioException catch (e) {
      print(
          '한끼 주제 투표 실패 (DioException): ${e.response?.statusCode} - ${e.response?.data}');
      throw Exception('Failed to connect to server: ${e.response?.data}');
    } catch (e) {
      print('한끼 주제 투표 실패 (기타 오류): $e');
      throw Exception('Failed to connect to server: $e');
    }
  }

  Future<VoteResponse> getVotes(int roomId) async {
    try {
      final response = await _clientProvider.get(
        ApiConstants.room + '/$roomId/question/votes',
      );
      if (response.statusCode == 200) {
        print('한끼 주제 투표 조회 성공');
        return VoteResponse.fromJson(response.data);
      } else {
        print('한끼 주제 투표 조회 실패: ${response.statusCode} - ${response.data}');
        throw Exception(
            'Failed to connect to server: ${response.statusMessage}');
      }
    } on DioException catch (e) {
      print(
          '한끼 주제 투표 조회 실패 (DioException): ${e.response?.statusCode} - ${e.response?.data}');
      throw Exception('Failed to connect to server: ${e.response?.data}');
    } catch (e) {
      print('한끼 주제 투표 조회 실패 (기타 오류): $e');
      throw Exception('Failed to connect to server: $e');
    }
  }
}
