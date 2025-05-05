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
        // 응답이 Map 타입인 경우, 'data' 키를 확인하고 처리
        if (response.data is Map<String, dynamic>) {
          Map<String, dynamic> data = response.data as Map<String, dynamic>;

          // 'data' 키가 있고 List 타입이면 정상적으로 처리
          if (data.containsKey('data') && data['data'] is List) {
            return MatchingResponse.fromJson(data);
          }

          // 'data' 키가 있지만 List가 아닌 경우 (빈 배열로 처리)
          else if (data.containsKey('data')) {
            print('경고: data 필드가 List 형식이 아닙니다. 빈 배열로 처리합니다.');
            return MatchingResponse.fromJson({'data': []});
          }

          // 'data' 키가 없는 경우 (빈 배열로 처리)
          else {
            print('경고: data 필드가 없습니다. 빈 배열로 처리합니다.');
            return MatchingResponse.fromJson({'data': []});
          }
        }

        // 그 외의 경우는 기존 방식대로 처리 (에러 가능성 있음)
        return MatchingResponse.fromJson(response.data);
      } else {
        print('매칭 조회 실패: ${response.statusCode} - ${response.data}');
        throw Exception(
            'Failed to connect to server: ${response.statusMessage}');
      }
    } catch (e) {
      print('매칭 조회 오류: $e');

      // 에러 발생 시 빈 배열로 처리
      return MatchingResponse.fromJson({'data': []});
    }
  }

  Future<MatchingResponse?> getMatchingsWithYm(int year, int month) async {
    try {
      final response =
          await _clientProvider.get('/matching/ym?year=$year&month=$month');

      print(
          '🔄 년/월 매칭 응답 구조: ${response.data.runtimeType}, 데이터: ${response.data}');

      if (response.statusCode == 200) {
        // 응답이 Map 타입인 경우, 'data' 키를 확인하고 처리
        if (response.data is Map<String, dynamic>) {
          Map<String, dynamic> data = response.data as Map<String, dynamic>;

          // 'data' 키가 있고 List 타입이면 정상적으로 처리
          if (data.containsKey('data') && data['data'] is List) {
            return MatchingResponse.fromJson(data);
          }

          // 'data' 키가 있지만 List가 아닌 경우 (빈 배열로 처리)
          else if (data.containsKey('data')) {
            print('경고: data 필드가 List 형식이 아닙니다. 빈 배열로 처리합니다.');
            return MatchingResponse.fromJson({'data': []});
          }

          // 'data' 키가 없는 경우 (빈 배열로 처리)
          else {
            print('경고: data 필드가 없습니다. 빈 배열로 처리합니다.');
            return MatchingResponse.fromJson({'data': []});
          }
        }

        // 그 외의 경우는 기존 방식대로 처리 (에러 가능성 있음)
        return MatchingResponse.fromJson(response.data);
      } else {
        print('년/월 매칭 조회 실패: ${response.statusCode} - ${response.data}');
        throw Exception(
            'Failed to connect to server: ${response.statusMessage}');
      }
    } catch (e) {
      print('년/월 매칭 조회 오류: $e');

      // 에러 발생 시 빈 배열로 처리
      return MatchingResponse.fromJson({'data': []});
    }
  }

  Future<MatchingDetailResponse?> getNearMatching() async {
    try {
      final response = await _clientProvider.get('/matching/near');

      print(
          '🔄 가까운 매칭 응답 구조: ${response.data.runtimeType}, 데이터: ${response.data}');

      if (response.statusCode == 200) {
        // 응답이 Map 타입인 경우, 'data' 키를 확인하고 처리
        if (response.data is Map<String, dynamic>) {
          Map<String, dynamic> data = response.data as Map<String, dynamic>;

          // 'data' 키가 있고 Map 타입이면 정상적으로 처리
          if (data.containsKey('data') &&
              data['data'] is Map<String, dynamic>) {
            return MatchingDetailResponse.fromJson(data);
          }

          // 'data' 키가 있지만 Map이 아닌 경우 또는 'data' 키가 없는 경우
          print('가까운 매칭 정보가 없습니다. null을 반환합니다.');
          return null;
        }

        // 그 외의 경우는 기존 방식대로 처리 (에러 가능성 있음)
        return MatchingDetailResponse.fromJson(response.data);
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
