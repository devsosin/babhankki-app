import 'dart:math';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import 'package:babhankki_app/services/upload/upload_service.dart';
import 'package:babhankki_app/services/upload/dto/upload_request.dart';

class ImageUploader extends ConsumerStatefulWidget {
  final bool isUploaded;

  final Function(String) onUploaded;
  final Function() onReset;

  ImageUploader(
      {required this.isUploaded,
      required this.onUploaded,
      required this.onReset});

  @override
  ConsumerState<ImageUploader> createState() => _ImageUploaderState();
}

class _ImageUploaderState extends ConsumerState<ImageUploader> {
  String? imagePath;
  XFile? imageFile;
  String size = '';
  bool isLoading = false;

  @override
  void initState() {
    super.initState();
  }

  Future<void> uploadImage(XFile file) async {
    setState(() {
      isLoading = true;
    });
    final uploadService = ref.read(uploadServiceProvider);
    final uploadResponse =
        await uploadService.uploadFile(UploadRequest(fileName: file.path));

    if (uploadResponse.data.presignedUrls.isNotEmpty) {
      final response = await Dio().put(
          uploadResponse.data.presignedUrls.first.url,
          data: await file.readAsBytes());

      print('ㅁ response: ${response.statusCode}');

      if (response.statusCode == 200) {
        setState(() {
          imagePath = file.path;
          getFileSize(file);
          isLoading = false;
        });
        widget.onUploaded(uploadResponse.data.presignedUrls.first.url
            .split('/')
            .last
            .split('?')
            .first);
      }
    }
  }

  Future<void> getFileSize(XFile file) async {
    final fileSize = await file.length();
    String fileStr = '';
    if (fileSize <= 0) {
      fileStr = "0 B";
    } else {
      const suffixes = ["B", "KB", "MB", "GB", "TB", "PB", "EB", "ZB", "YB"];
      var i = (log(fileSize) / log(1024)).floor();
      fileStr =
          "${(fileSize / pow(1024, i)).toStringAsFixed(2)} ${suffixes[i]}";
    }

    setState(() {
      size = fileStr;
    });
  }

  @override
  Widget build(BuildContext context) {
    // 갤러리에서 이미지 선택
    return isLoading
        ? Center(child: CircularProgressIndicator())
        : !widget.isUploaded
            ? GestureDetector(
                onTap: () {
                  ImagePicker()
                      .pickImage(source: ImageSource.gallery)
                      .then((value) async {
                    // 서버에서 s3 받은 뒤 업로드
                    uploadImage(value!);
                  });
                },
                child: Container(
                  width: double.infinity,
                  height: 180,
                  decoration: BoxDecoration(
                    color: Color(0xFFF5F5F5),
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: Color(0xFFE0E0E0)),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.add, size: 60),
                      SizedBox(height: 20),
                      Text('이미지를 등록해주세요',
                          style: TextStyle(
                            fontFamily: 'Pretendard',
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                          )),
                    ],
                  ),
                ),
              )
            : Container(
                width: double.infinity,
                padding: EdgeInsets.symmetric(vertical: 16, horizontal: 10),
                decoration: BoxDecoration(
                  color: Color(0xFFF5F5F5),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: Color(0xFFE0E0E0)),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        SizedBox(width: 10),
                        Text(imagePath?.split('/').last ?? '',
                            style: TextStyle(
                              fontFamily: 'Pretendard',
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                            )),
                        Text(' ($size)',
                            style: TextStyle(
                              fontFamily: 'Pretendard',
                              fontSize: 12,
                              fontWeight: FontWeight.w400,
                              color: Color(0xFF929292),
                            )),
                      ],
                    ),
                    GestureDetector(
                      onTap: widget.onReset,
                      child: Icon(Icons.close, size: 24),
                    ),
                  ],
                ),
              );
  }
}
