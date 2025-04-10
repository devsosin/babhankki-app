import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/auth_provider.dart';
import './home_screen.dart';
import '../components/atoms/button.dart';
import '../components/responsive_button.dart';

class PhoneVerificationScreen extends StatefulWidget {
  const PhoneVerificationScreen({super.key});

  @override
  State<PhoneVerificationScreen> createState() =>
      _PhoneVerificationScreenState();
}

class _PhoneVerificationScreenState extends State<PhoneVerificationScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _birthDateController = TextEditingController();
  final _verificationCodeController = TextEditingController();
  bool _isVerificationRequested = false;
  bool _isVerified = false;

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _birthDateController.dispose();
    _verificationCodeController.dispose();
    super.dispose();
  }

  Future<void> _requestVerificationCode() async {
    if (_phoneController.text.isEmpty) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('휴대폰 번호를 입력해주세요')));
      return;
    }

    try {
      await context.read<AuthProvider>().requestVerificationCode(
            _phoneController.text,
          );
      setState(() {
        _isVerificationRequested = true;
      });
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(e.toString())));
    }
  }

  Future<void> _verifyAndSignUp() async {
    if (!_formKey.currentState!.validate()) return;

    try {
      final authProvider = context.read<AuthProvider>();

      final isVerified = await authProvider.verifyPhone(
        phoneNumber: _phoneController.text,
        verificationCode: _verificationCodeController.text,
      );

      if (!isVerified) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('인증번호가 올바르지 않습니다')));
        return;
      }

      await authProvider.signUp(
        name: _nameController.text,
        phoneNumber: _phoneController.text,
        birthDate: _birthDateController.text,
      );

      Navigator.of(
        context,
      ).pushReplacement(MaterialPageRoute(builder: (context) => HomeScreen()));
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(e.toString())));
    }
  }

  Widget _buildVerificationButton(bool isEnabled) {
    return ResponsiveButton(
      text: '인증번호 요청',
      onPressed: isEnabled ? _requestVerificationCode : null,
      backgroundColor: isEnabled ? Color(0xFFE67624) : Color(0xFFE0E0E0),
      textColor: Colors.white,
      baseFontSize: 16,
      basePadding: 16,
    );
  }

  Widget _buildCompleteButton(bool isEnabled) {
    return ResponsiveButton(
      text: '완료',
      onPressed: isEnabled ? _verifyAndSignUp : null,
      backgroundColor: isEnabled ? Color(0xFFE67624) : Color(0xFFE0E0E0),
      textColor: Colors.white,
      baseFontSize: 16,
      basePadding: 16,
    );
  }

  @override
  Widget build(BuildContext context) {
    final bool isFormValid = _nameController.text.isNotEmpty &&
        _phoneController.text.isNotEmpty &&
        _verificationCodeController.text.isNotEmpty &&
        _isVerified;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          '회원가입',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w600,
            height: 26 / 20,
            letterSpacing: -0.5,
            color: Colors.black,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '휴대폰 번호를 입력해주세요',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w700,
                  height: 30 / 22,
                  letterSpacing: -0.0075,
                  color: Color(0xFF262627),
                ),
              ),
              SizedBox(height: 12),
              Text(
                '입력해주신 정보로 알림톡을 보내드려요.',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  height: 24 / 14,
                  letterSpacing: -0.005,
                  color: Color(0xFF505050).withOpacity(0.33),
                ),
              ),
              SizedBox(height: 32),
              Text(
                '이름',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  height: 1,
                  letterSpacing: -0.0025,
                  color: Colors.black,
                ),
              ),
              SizedBox(height: 8),
              TextField(
                controller: _nameController,
                keyboardType: TextInputType.name,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  height: 18 / 14,
                  letterSpacing: -0.0025,
                ),
                decoration: InputDecoration(
                  hintText: '이름을 입력해주세요',
                  hintStyle: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    height: 18 / 14,
                    letterSpacing: -0.0025,
                    color: Color(0xFF9E9E9E),
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: BorderSide(color: Color(0xFFE0E0E0)),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: BorderSide(color: Color(0xFFE0E0E0)),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: BorderSide(color: Color(0xFFE67624)),
                  ),
                  contentPadding: EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 12,
                  ),
                ),
                onChanged: (value) => setState(() {}),
              ),
              SizedBox(height: 20),
              Text(
                '생년월일',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  height: 1,
                  letterSpacing: -0.0025,
                  color: Colors.black,
                ),
              ),
              SizedBox(height: 8),
              TextField(
                controller: _birthDateController,
                keyboardType: TextInputType.number,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  height: 18 / 14,
                  letterSpacing: -0.0025,
                ),
                decoration: InputDecoration(
                  hintText: '8자리 ex) 19900101',
                  hintStyle: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    height: 18 / 14,
                    letterSpacing: -0.0025,
                    color: Color(0xFF9E9E9E),
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: BorderSide(color: Color(0xFFE0E0E0)),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: BorderSide(color: Color(0xFFE0E0E0)),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: BorderSide(color: Color(0xFFE67624)),
                  ),
                  contentPadding: EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 12,
                  ),
                ),
                onChanged: (value) => setState(() {}),
              ),
              SizedBox(height: 20),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '휴대폰 번호',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      height: 1,
                      letterSpacing: -0.0025,
                      color: Colors.black,
                    ),
                  ),
                  SizedBox(height: 8),
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: _phoneController,
                          keyboardType: TextInputType.phone,
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                            height: 18 / 14,
                            letterSpacing: -0.0025,
                          ),
                          decoration: InputDecoration(
                            hintText: '전화번호를 입력해주세요',
                            hintStyle: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                              height: 18 / 14,
                              letterSpacing: -0.0025,
                              color: Color(0xFF9E9E9E),
                            ),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(16),
                              borderSide: BorderSide(color: Color(0xFFE0E0E0)),
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(16),
                              borderSide: BorderSide(color: Color(0xFFE0E0E0)),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(16),
                              borderSide: BorderSide(color: Color(0xFFE67624)),
                            ),
                            contentPadding: EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 12,
                            ),
                          ),
                          onChanged: (value) => setState(() {}),
                        ),
                      ),
                      SizedBox(width: 12),
                      CustomButton(
                        text: '인증요청',
                        size: ButtonSize.small,
                        isEnabled: _phoneController.text.isNotEmpty,
                        onPressed: _requestVerificationCode,
                      ),
                    ],
                  ),
                ],
              ),
              if (_isVerificationRequested) ...[
                SizedBox(height: 20),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '인증번호',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        height: 1,
                        letterSpacing: -0.0025,
                        color: Colors.black,
                      ),
                    ),
                    SizedBox(height: 8),
                    Row(
                      children: [
                        Expanded(
                          child: TextField(
                            controller: _verificationCodeController,
                            keyboardType: TextInputType.number,
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                              height: 18 / 14,
                              letterSpacing: -0.0025,
                            ),
                            decoration: InputDecoration(
                              hintText: '인증번호를 입력해주세요',
                              hintStyle: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w500,
                                height: 18 / 14,
                                letterSpacing: -0.0025,
                                color: Color(0xFF9E9E9E),
                              ),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(16),
                                borderSide: BorderSide(
                                  color: Color(0xFFE0E0E0),
                                ),
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(16),
                                borderSide: BorderSide(
                                  color: Color(0xFFE0E0E0),
                                ),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(16),
                                borderSide: BorderSide(
                                  color: Color(0xFFE67624),
                                ),
                              ),
                              contentPadding: EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 12,
                              ),
                            ),
                            onChanged: (value) => setState(() {}),
                          ),
                        ),
                        SizedBox(width: 12),
                        CustomButton(
                          text: '인증완료',
                          size: ButtonSize.small,
                          isEnabled:
                              _verificationCodeController.text.isNotEmpty,
                          onPressed: _verifyAndSignUp,
                        ),
                      ],
                    ),
                  ],
                ),
              ],
              SizedBox(height: 40),
              _buildCompleteButton(isFormValid),
            ],
          ),
        ),
      ),
    );
  }
}
