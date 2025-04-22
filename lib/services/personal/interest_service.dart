import 'package:babhankki_app/core/module/network/http_client.dart';
import 'package:babhankki_app/services/personal/dto/interest_response.dart';
import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final interestServiceProvider = Provider<InterestService>((ref) {
  return InterestService(client: ref.watch(httpClientProvider));
});

class InterestService {
  final Dio _clientProvider;

  InterestService({required Dio client}) : _clientProvider = client;

  Future<InterestResponse> getInterests() async {
    final response = await _clientProvider.get('/interest?is_active=true');
    if (response.statusCode == 200) {
      return InterestResponse.fromJson(response.data);
    } else {
      throw Exception('Failed to load interests');
    }
  }

  Future<void> saveInterests(List<int> interestIds) async {
    final response = await _clientProvider.post('/interest/user', data: {
      'interest_ids': interestIds,
    });
    if (response.statusCode == 201) {
      return response.data;
    } else {
      throw Exception('Failed to save interests');
    }
  }
}
