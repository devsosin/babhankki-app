import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';

class ProfileEditScreen extends StatefulWidget {
  const ProfileEditScreen({Key? key}) : super(key: key);

  @override
  State<ProfileEditScreen> createState() => _ProfileEditScreenState();
}

class _ProfileEditScreenState extends State<ProfileEditScreen> {
  final TextEditingController _nameController = TextEditingController();
  File? _imageFile;
  final ImagePicker _picker = ImagePicker();

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  Future<void> _pickImage() async {
    final XFile? image = await _picker.pickImage(source: ImageSource.gallery);
    if (image != null) {
      setState(() {
        _imageFile = File(image.path);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Color(0xFF262627)),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'profile.edit'.tr(),
          style: TextStyle(
            color: Colors.black,
            fontSize: 16,
            fontWeight: FontWeight.w600,
            fontFamily: 'Pretendard',
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(height: 20),
              // 프로필 이미지
              Center(
                child: Column(
                  children: [
                    GestureDetector(
                      onTap: _pickImage,
                      child: Container(
                        width: 100,
                        height: 100,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.grey[200],
                        ),
                        child: _imageFile != null
                            ? ClipOval(
                                child: Image.file(
                                  _imageFile!,
                                  width: 100,
                                  height: 100,
                                  fit: BoxFit.cover,
                                ),
                              )
                            : Icon(Icons.person, size: 60, color: Colors.grey),
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      'profile.image'.tr(),
                      style: TextStyle(
                        color: Color(0xFF0E77EA),
                        fontSize: 12,
                        fontWeight: FontWeight.w400,
                        letterSpacing: -0.025,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 32),
              // 이름 입력
              _buildProfileItem(
                '이름'.tr(),
                TextField(
                  controller: _nameController,
                  textAlign: TextAlign.right,
                  decoration: InputDecoration(
                    border: InputBorder.none,
                    hintText: '최재진',
                    hintStyle: TextStyle(
                      color: Color(0xFF262627),
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ),
              ),
              // MBTI 선택
              _buildProfileItem(
                'MBTI'.tr(),
                GestureDetector(
                  onTap: () {
                    // TODO: MBTI 선택 화면으로 이동
                  },
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          'INTJ',
                          textAlign: TextAlign.right,
                          style: TextStyle(
                            color: Color(0xFF262627),
                            fontSize: 14,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ),
                      SizedBox(width: 10),
                      Icon(
                        Icons.chevron_right,
                        color: Color(0xFF262627).withOpacity(0.4),
                        size: 24,
                      ),
                    ],
                  ),
                ),
              ),
              // Big-Five 점수
              _buildProfileItem(
                'Big-Five'.tr(),
                GestureDetector(
                  onTap: () {
                    // TODO: Big-Five 테스트 화면으로 이동
                  },
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          '48',
                          textAlign: TextAlign.right,
                          style: TextStyle(
                            color: Color(0xFF262627),
                            fontSize: 14,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ),
                      SizedBox(width: 10),
                      Icon(
                        Icons.chevron_right,
                        color: Color(0xFF262627).withOpacity(0.4),
                        size: 24,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildProfileItem(String label, Widget content) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 5),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(
            color: Color(0xFFE0E0E0),
            width: 1,
          ),
        ),
      ),
      child: Row(
        children: [
          Text(
            label,
            style: TextStyle(
              color: Colors.black,
              fontSize: 14,
              fontWeight: FontWeight.w400,
            ),
          ),
          SizedBox(width: 20),
          Expanded(child: content),
        ],
      ),
    );
  }
}
