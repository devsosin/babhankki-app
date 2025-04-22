import 'package:babhankki_app/core/module/network/http_client.dart';
import 'package:babhankki_app/services/upload/dto/upload_request.dart';
import 'package:babhankki_app/services/upload/dto/upload_response.dart';
import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final uploadServiceProvider = Provider<UploadService>((ref) {
  return UploadService(client: ref.watch(httpClientProvider));
});

class UploadService {
  final Dio _clientProvider;

  UploadService({required Dio client}) : _clientProvider = client;

  Future<UploadResponse> uploadFile(UploadRequest request) async {
    final response = await _clientProvider.post(
      '/image',
      data: request.toJson(),
    );

    if (response.statusCode == 201) {
      return UploadResponse.fromJson(response.data);
    } else {
      throw Exception('Failed to connect to server: ${response.statusMessage}');
    }
  }
}
