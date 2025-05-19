import 'package:babhankki_app/core/constants/api_constants.dart';
import 'package:babhankki_app/models/profile/profile.dart';
import 'package:babhankki_app/services/profile/profile_service.dart';
import 'package:babhankki_app/services/profile/dto/profile_response.dart';
import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';

class ProfileEditScreen extends ConsumerStatefulWidget {
  final Profile? profile;

  const ProfileEditScreen({Key? key, this.profile}) : super(key: key);

  @override
  ConsumerState<ProfileEditScreen> createState() => _ProfileEditScreenState();
}

class _ProfileEditScreenState extends ConsumerState<ProfileEditScreen> {
  final TextEditingController _nameController = TextEditingController();
  File? _imageFile;
  final ImagePicker _picker = ImagePicker();
  bool _isLoading = true;
  String? _imageKey;

  // MBTI 관련 상태
  String? _selectedEI;
  String? _selectedSN;
  String? _selectedTF;
  String? _selectedPJ;

  // 직업 및 지역 관련 상태
  String? _selectedJob;
  List<String> _selectedRegions = [];

  // 직업 목록
  final List<String> _jobs = [
    '직장인',
    '대학생',
    '사업자',
    '자영업',
    '프리랜서',
    '취업준비생',
    '기타'
  ];

  // 지역 목록
  final List<String> _regions = ['강남', '홍대', '성수', '을지로', '기타'];

  @override
  void initState() {
    super.initState();
    _loadProfile();
  }

  Future<void> _loadProfile() async {
    setState(() {
      _isLoading = true;
    });

    try {
      final profileService = ref.read(profileServiceProvider);
      final profileResponse = await profileService.getProfile();

      if (profileResponse != null) {
        final profile = profileResponse.toProfile();

        setState(() {
          _nameController.text = profile.nickname ?? '';
          _imageKey = profile.proofKey;

          // MBTI 분해하여 설정 (있는 경우)
          final mbti = profile.mbti;
          if (mbti != null && mbti.length == 4) {
            _selectedEI = mbti[0] == 'E' ? 'E' : 'I';
            _selectedSN = mbti[1] == 'S' ? 'S' : 'N';
            _selectedTF = mbti[2] == 'T' ? 'T' : 'F';
            _selectedPJ = mbti[3] == 'P' ? 'P' : 'J';
          }

          // 지역 설정 (저장된 지역이 있는 경우 쉼표로 분리)
          if (profile.regions != null && profile.regions!.isNotEmpty) {
            _selectedRegions = profile.regions!.split(',');
          }

          // 향후 API에 직업 필드가 추가되면 아래 주석을 해제
          // _selectedJob = profile.job;
          _selectedJob = _jobs.first; // 기본값으로 설정

          _isLoading = false;
        });

        print('프로필 로드 완료: ${profile.nickname}');
      } else {
        setState(() {
          _isLoading = false;
        });
      }
    } catch (e) {
      print('프로필 로드 실패: $e');
      setState(() {
        _isLoading = false;
      });
    }
  }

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
        _imageKey = null; // 새 이미지를 선택하면 기존 이미지 키 무효화
      });
    }
  }

  String? _getMbti() {
    if (_selectedEI != null &&
        _selectedSN != null &&
        _selectedTF != null &&
        _selectedPJ != null) {
      return '$_selectedEI$_selectedSN$_selectedTF$_selectedPJ';
    }
    return null;
  }

  Future<void> _saveProfile() async {
    if (_nameController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('닉네임을 입력해주세요')),
      );
      return;
    }

    final mbti = _getMbti();
    if (mbti == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('MBTI를 모두 선택해주세요')),
      );
      return;
    }

    if (_selectedJob == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('직업을 선택해주세요')),
      );
      return;
    }

    if (_selectedRegions.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('선호 지역을 최소 한 개 이상 선택해주세요')),
      );
      return;
    }

    setState(() {
      _isLoading = true;
    });

    try {
      final profileService = ref.read(profileServiceProvider);

      // 새 이미지가 있는 경우 먼저 업로드
      String? newImageKey = _imageKey;
      if (_imageFile != null) {
        newImageKey = await profileService.uploadProfileImage(_imageFile!);
      }

      // 프로필 업데이트 - 선택된 지역들을 쉼표로 구분된 문자열로 변환
      await profileService.updateProfile(
        nickname: _nameController.text,
        mbti: mbti,
        proofKey: newImageKey,
        regions: _selectedRegions.join(','),
        // job 필드가 추가되면 아래 주석을 해제하여 전송
        // job: _selectedJob,
      );

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('프로필이 업데이트되었습니다')),
      );

      Navigator.pop(context, true); // 성공 결과 반환
    } catch (e) {
      print('프로필 업데이트 실패: $e');
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('프로필 업데이트 실패: $e')),
      );
    } finally {
      setState(() {
        _isLoading = false;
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
          '프로필',
          style: TextStyle(
            color: Colors.black,
            fontSize: 16,
            fontWeight: FontWeight.w600,
            fontFamily: 'Pretendard Variable',
          ),
        ),
        centerTitle: true,
      ),
      body: _isLoading
          ? Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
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
                              width: 120,
                              height: 120,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: Color(0xFF29B6F6),
                              ),
                              child: _imageFile != null
                                  ? ClipOval(
                                      child: Image.file(
                                        _imageFile!,
                                        width: 120,
                                        height: 120,
                                        fit: BoxFit.cover,
                                      ),
                                    )
                                  : _imageKey != null
                                      ? ClipOval(
                                          child: Image.network(
                                            ApiConstants.getImageUrl(
                                                _imageKey!),
                                            width: 120,
                                            height: 120,
                                            fit: BoxFit.cover,
                                            errorBuilder:
                                                (context, error, stackTrace) {
                                              print('프로필 이미지 로드 실패: $error');
                                              return Icon(
                                                Icons.person,
                                                size: 60,
                                                color: Colors.white,
                                              );
                                            },
                                          ),
                                        )
                                      : Icon(Icons.person,
                                          size: 60, color: Colors.white),
                            ),
                          ),
                          SizedBox(height: 4),
                          Text(
                            '프로필 이미지',
                            style: TextStyle(
                              color: Color(0xFF29B6F6),
                              fontSize: 12,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 32),

                    // 닉네임 섹션
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '닉네임',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                            color: Color(0xFF262627),
                          ),
                        ),
                        SizedBox(height: 8),
                        Row(
                          children: [
                            Expanded(
                              child: Container(
                                height: 56,
                                decoration: BoxDecoration(
                                  border: Border.all(color: Color(0xFFE0E0E0)),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                padding: EdgeInsets.symmetric(horizontal: 16),
                                child: TextField(
                                  controller: _nameController,
                                  decoration: InputDecoration(
                                    border: InputBorder.none,
                                    hintText: '닉네임을 입력해주세요.',
                                    hintStyle: TextStyle(
                                      color: Color(0xFF9E9E9E),
                                      fontSize: 14,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            SizedBox(width: 8),
                            ElevatedButton(
                              onPressed: () {
                                // 중복확인 로직 구현
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(content: Text('사용 가능한 닉네임입니다.')),
                                );
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Color(0xFFE0E0E0),
                                foregroundColor: Color(0xFF262627),
                                minimumSize: Size(100, 56),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8),
                                ),
                              ),
                              child: Text(
                                '중복확인',
                                style: TextStyle(
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 4),
                        Text(
                          '사용 가능한 닉네임입니다.',
                          style: TextStyle(
                            color: Colors.green,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 24),

                    // MBTI 섹션
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'MBTI',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                            color: Color(0xFF262627),
                          ),
                        ),
                        SizedBox(height: 16),
                        // E/I 선택
                        Row(
                          children: [
                            _buildMbtiButton('E', _selectedEI == 'E', () {
                              setState(() => _selectedEI = 'E');
                            }),
                            SizedBox(width: 8),
                            _buildMbtiButton('I', _selectedEI == 'I', () {
                              setState(() => _selectedEI = 'I');
                            }),
                          ],
                        ),
                        SizedBox(height: 8),
                        // S/N 선택
                        Row(
                          children: [
                            _buildMbtiButton('S', _selectedSN == 'S', () {
                              setState(() => _selectedSN = 'S');
                            }),
                            SizedBox(width: 8),
                            _buildMbtiButton('N', _selectedSN == 'N', () {
                              setState(() => _selectedSN = 'N');
                            }),
                          ],
                        ),
                        SizedBox(height: 8),
                        // T/F 선택
                        Row(
                          children: [
                            _buildMbtiButton('T', _selectedTF == 'T', () {
                              setState(() => _selectedTF = 'T');
                            }),
                            SizedBox(width: 8),
                            _buildMbtiButton('F', _selectedTF == 'F', () {
                              setState(() => _selectedTF = 'F');
                            }),
                          ],
                        ),
                        SizedBox(height: 8),
                        // P/J 선택
                        Row(
                          children: [
                            _buildMbtiButton('P', _selectedPJ == 'P', () {
                              setState(() => _selectedPJ = 'P');
                            }),
                            SizedBox(width: 8),
                            _buildMbtiButton('J', _selectedPJ == 'J', () {
                              setState(() => _selectedPJ = 'J');
                            }),
                          ],
                        ),
                      ],
                    ),
                    SizedBox(height: 24),

                    // 직업 섹션
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '직업',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                            color: Color(0xFF262627),
                          ),
                        ),
                        SizedBox(height: 16),
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: _jobs.map((job) {
                            return _buildSelectionButton(
                                job, _selectedJob == job, () {
                              setState(() => _selectedJob = job);
                            });
                          }).toList(),
                        ),
                      ],
                    ),
                    SizedBox(height: 24),

                    // 선호 지역 섹션 (다중 선택)
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '선호 지역 (다중 선택 가능)',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                            color: Color(0xFF262627),
                          ),
                        ),
                        SizedBox(height: 16),
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: _regions.map((region) {
                            return _buildMultiSelectionButton(
                                region, _selectedRegions.contains(region), () {
                              setState(() {
                                if (_selectedRegions.contains(region)) {
                                  _selectedRegions.remove(region);
                                } else {
                                  _selectedRegions.add(region);
                                }
                              });
                            });
                          }).toList(),
                        ),
                      ],
                    ),
                    SizedBox(height: 40),

                    // 저장 버튼
                    ElevatedButton(
                      onPressed: _saveProfile,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Color(0xFFE67624),
                        minimumSize: Size(double.infinity, 56),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      child: Text(
                        '저장하기',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                    SizedBox(height: 20),
                  ],
                ),
              ),
            ),
    );
  }

  Widget _buildMbtiButton(String text, bool isSelected, VoidCallback onTap) {
    return Expanded(
      child: InkWell(
        onTap: onTap,
        child: Container(
          height: 56,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            border: Border.all(
              color: isSelected ? Color(0xFFE67624) : Color(0xFFE0E0E0),
            ),
            borderRadius: BorderRadius.circular(8),
            color: isSelected ? Color(0xFFFFF3E0) : Colors.white,
          ),
          child: Text(
            text,
            style: TextStyle(
              color: isSelected ? Color(0xFFE67624) : Color(0xFF757575),
              fontSize: 16,
              fontWeight: isSelected ? FontWeight.w700 : FontWeight.w400,
            ),
          ),
        ),
      ),
    );
  }

  // 단일 선택 버튼 (직업용)
  Widget _buildSelectionButton(
      String text, bool isSelected, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        decoration: BoxDecoration(
          border: Border.all(
            color: isSelected ? Color(0xFFE67624) : Color(0xFFE0E0E0),
          ),
          borderRadius: BorderRadius.circular(50),
          color: isSelected ? Color(0xFFFFF3E0) : Colors.white,
        ),
        child: Text(
          text,
          style: TextStyle(
            color: isSelected ? Color(0xFFE67624) : Color(0xFF757575),
            fontSize: 14,
            fontWeight: isSelected ? FontWeight.w500 : FontWeight.w400,
          ),
        ),
      ),
    );
  }

  // 다중 선택 버튼 (지역용)
  Widget _buildMultiSelectionButton(
      String text, bool isSelected, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        decoration: BoxDecoration(
          border: Border.all(
            color: isSelected ? Color(0xFFE67624) : Color(0xFFE0E0E0),
          ),
          borderRadius: BorderRadius.circular(50),
          color: isSelected ? Color(0xFFFFF3E0) : Colors.white,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              text,
              style: TextStyle(
                color: isSelected ? Color(0xFFE67624) : Color(0xFF757575),
                fontSize: 14,
                fontWeight: isSelected ? FontWeight.w500 : FontWeight.w400,
              ),
            ),
            if (isSelected) ...[
              SizedBox(width: 6),
              Icon(
                Icons.check_circle,
                color: Color(0xFFE67624),
                size: 16,
              ),
            ],
          ],
        ),
      ),
    );
  }
}
