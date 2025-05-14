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
<<<<<<< Updated upstream
=======
  static const String pushToken = '/push';
  static const String fileUpload = '/file';
>>>>>>> Stashed changes

  // 에러 코드
  static const String invalidInput = 'INVALID_INPUT';

  // 이미지 URL 생성 헬퍼 메서드
  static String getImageUrl(String? imageKey) {
    if (imageKey == null || imageKey.isEmpty) {
      print('imageKey가 없습니다.');
      return ''; // 이미지 키가 없을 경우 빈 문자열 반환
    }

    // imageKey가 http 또는 https로 시작하는 경우 전체 URL로 간주
    if (imageKey.startsWith('http://') || imageKey.startsWith('https://')) {
      print('imageKey가 http 또는 https로 시작합니다.');
      return imageKey;
    }
    print('imageKey: $imageKey');
    print('${cloudFrontUrl}$imagePath/raw/$imageKey');

    // CloudFront URL과 이미지 경로를 결합하여 /image/raw/키 형식으로 반환
    return '$cloudFrontUrl$imagePath/raw/$imageKey';
  }
}
