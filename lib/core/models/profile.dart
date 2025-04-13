class Profile {
  final int userId;
  final String? imageKey;
  final String? mbti;
  final int? bigfive;
  final int score;

  const Profile({
    required this.userId,
    this.imageKey,
    this.mbti,
    this.bigfive,
    required this.score,
  });

  factory Profile.fromJson(Map<String, dynamic> json) => Profile(
        userId: json['user_id'] as int,
        imageKey: json['image_key'] as String?,
        mbti: json['mbti'] as String?,
        bigfive: json['bigfive'] as int?,
        score: json['score'] as int,
      );

  Map<String, dynamic> toJson() => {
        'user_id': userId,
        if (imageKey != null) 'image_key': imageKey,
        if (mbti != null) 'mbti': mbti,
        if (bigfive != null) 'bigfive': bigfive,
        'score': score,
      };
}
