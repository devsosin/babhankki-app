import 'package:babhankki_app/core/module/network/http_client.dart';
import 'package:babhankki_app/services/personal/dto/personal_request.dart';
import 'package:babhankki_app/services/personal/dto/personal_response.dart';
import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final personalServiceProvider = Provider<PersonalService>((ref) {
  return PersonalService(client: ref.watch(httpClientProvider));
});

class PersonalService {
  final Dio _clientProvider;

  PersonalService({required Dio client}) : _clientProvider = client;

  Future<PersonalResponse> getPersonalQuestions() async {
    final response =
        await _clientProvider.get('/personal/question?is_active=true');
    if (response.statusCode == 200) {
      return PersonalResponse.fromJson(response.data);
    } else {
      throw Exception('Failed to load personal questions');
    }
  }

  Future<void> createPersonalTest(List<PersonalAnswer> answers) async {
    final response = await _clientProvider.post('/personal', data: {
      'answers': answers.map((e) => e.toJson()).toList(),
    });

    if (response.statusCode == 201) {
      return;
    } else {
      throw Exception('Failed to create personal test');
    }
  }
}
