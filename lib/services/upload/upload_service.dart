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
    try {
      print('파일 업로드 요청: ${request.toJson()}');

      final response = await _clientProvider.post(
        '/image',
        data: request.toJson(),
      );

      if (response.statusCode == 201) {
        print('파일 업로드 요청 성공: ${response.data}');
        return UploadResponse.fromJson(response.data);
      } else {
        print('파일 업로드 요청 실패: ${response.statusCode} - ${response.data}');
        throw Exception(
            'Failed to connect to server: ${response.statusMessage}');
      }
    } on DioException catch (e) {
      print(
          '파일 업로드 실패 (DioException): ${e.response?.statusCode} - ${e.response?.data}');
      throw Exception('Failed to upload file: $e');
    } catch (e) {
      print('파일 업로드 실패 (기타 오류): $e');
      throw Exception('Failed to upload file: $e');
    }
  }
}
