import 'package:babhankki_app/core/module/network/http_client.dart';
import 'package:babhankki_app/services/matching/dto/matching_response.dart';
import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final matchingServiceProvider = Provider<MatchingService>((ref) {
  return MatchingService(client: ref.watch(httpClientProvider));
});

class MatchingService {
  final Dio _clientProvider;

  MatchingService({required Dio client}) : _clientProvider = client;

  Future<MatchingResponse?> getMatchings() async {
    try {
      final response = await _clientProvider.get('/matching');

      print('🔄 매칭 응답 구조: ${response.data.runtimeType}, 데이터: ${response.data}');

      if (response.statusCode == 200) {
        return MatchingResponse.fromJson(response.data);
      } else {
        print('매칭 조회 실패: ${response.statusCode} - ${response.data}');
        throw Exception(
            'Failed to connect to server: ${response.statusMessage}');
      }
    } catch (e) {
      print('매칭 조회 오류: $e');
      throw Exception('Failed to connect to server: $e');
    }
  }

  Future<MatchingResponse?> getMatchingsWithYm(int year, int month) async {
    try {
      final response =
          await _clientProvider.get('/matching/ym?year=$year&month=$month');

      print(
          '🔄 년/월 매칭 응답 구조: ${response.data.runtimeType}, 데이터: ${response.data}');

      if (response.statusCode == 200) {
        return MatchingResponse.fromJson(response.data);
      } else {
        print('년/월 매칭 조회 실패: ${response.statusCode} - ${response.data}');
        throw Exception(
            'Failed to connect to server: ${response.statusMessage}');
      }
    } catch (e) {
      print('년/월 매칭 조회 오류: $e');
      throw Exception('Failed to connect to server: $e');
    }
  }

  Future<MatchingDetailResponse?> getNearMatching() async {
    try {
      final response = await _clientProvider.get('/matching/near');

      print(
          '🔄 가까운 매칭 응답 구조: ${response.data.runtimeType}, 데이터: ${response.data}');

      if (response.statusCode == 200) {
        if (response.data is Map<String, dynamic> &&
            response.data.containsKey('data') &&
            response.data['data'] != null) {
          return MatchingDetailResponse.fromJson(response.data);
        } else {
          print('가까운 매칭 정보가 없습니다. null을 반환합니다.');
          return null;
        }
      } else {
        print('가까운 매칭 조회 실패: ${response.statusCode} - ${response.data}');
        return null;
      }
    } catch (e) {
      print('🔄 가까운 매칭 조회 실패 : $e');
      return null;
    }
  }

  Future<void> applyMatching(int id) async {
    try {
      final response = await _clientProvider.post('/matching/group/$id');

      print('🔄 매칭 신청 응답 : ${response.data}');

      if (response.statusCode == 201) {
        return response.data;
      } else {
        throw Exception(
            'Failed to connect to server: ${response.statusMessage}');
      }
    } on DioException catch (e) {
      if (e.response?.statusCode == 400) {
        throw Exception(e.response?.data);
      } else {
        throw Exception('Failed to connect to server: $e');
      }
    } catch (e) {
      throw Exception('Failed to connect to server: $e');
    }
  }

  Future<void> cancelMatching(int id) async {
    try {
      final response = await _clientProvider.delete('/matching/group/$id');

      print('🔄 매칭 취소 응답 : ${response.data}');

      if (response.statusCode == 200) {
        return response.data;
      }
    } on DioException catch (e) {
      if (e.response?.statusCode == 400) {
        throw Exception(e.response?.data);
      } else {
        throw Exception('Failed to connect to server: $e');
      }
    } catch (e) {
      throw Exception('Failed to connect to server: $e');
    }
  }
}
