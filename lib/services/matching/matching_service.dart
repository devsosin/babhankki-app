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

      // print('🔄 매칭 응답 : ${response.data}');

      if (response.statusCode == 200) {
        return MatchingResponse.fromJson(response.data);
      } else {
        throw Exception(
            'Failed to connect to server: ${response.statusMessage}');
      }
    } catch (e) {
      throw Exception('Failed to connect to server: $e');
    }
  }

  Future<MatchingResponse?> getMatchingsWithYm(int year, int month) async {
    try {
      final response =
          await _clientProvider.get('/matching/ym?year=$year&month=$month');

      // print('🔄 매칭 응답 : ${response.data}');

      if (response.statusCode == 200) {
        return MatchingResponse.fromJson(response.data);
      } else {
        throw Exception(
            'Failed to connect to server: ${response.statusMessage}');
      }
    } catch (e) {
      throw Exception('Failed to connect to server: $e');
    }
  }

  Future<MatchingDetailResponse?> getNearMatching() async {
    try {
      final response = await _clientProvider.get('/matching/near');

      if (response.statusCode == 200) {
        return MatchingDetailResponse.fromJson(response.data);
      } else {
        throw Exception(
            'Failed to connect to server: ${response.statusMessage}');
      }
    } catch (e) {
      throw Exception('Failed to connect to server: $e');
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
