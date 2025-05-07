class ApiConstants {
  static const String baseUrl = 'http://13.125.166.80/api/v1';
  static const String cloudFrontUrl = 'https://d2tvgq6bzv0p3z.cloudfront.net';

  // 이미지 및 증명서 경로
  static const String imagePath = '/image';
  static const String proofPath = '/proof';

  // API 엔드포인트
  static const String login = '/auth/login';
  static const String signup = '/auth/signup';
  static const String profile = '/profile';
  static const String requestCode = '/auth/request-code';
  static const String verify = '/auth/verify';
  static const String pushToken = '/push';

  // 에러 코드
  static const String invalidInput = 'INVALID_INPUT';
}
