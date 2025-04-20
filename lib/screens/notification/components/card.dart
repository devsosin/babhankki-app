import 'package:babhankki_app/services/notification/dto/notification_response.dart'
    as notification;
import 'package:flutter/material.dart';

class NotificationCard extends StatelessWidget {
  final notification.Notification targetNotification;
  final void Function() onTap;

  const NotificationCard({
    required this.targetNotification,
    required this.onTap,
  });

  String changeToTime(DateTime dateTime) {
    final now = DateTime.now();
    final difference = now.difference(dateTime);
    if (difference.inSeconds < 5) {
      return '방금 전';
    } else if (difference.inSeconds < 60) {
      return '${difference.inSeconds}초 전';
    } else if (difference.inMinutes < 60) {
      return '${difference.inMinutes}분 전';
    } else if (difference.inHours < 24) {
      return '${difference.inHours}시간 전';
    } else if (difference.inDays < 30) {
      return '${difference.inDays}일 전';
    } else if (difference.inDays < 365) {
      return '${difference.inDays ~/ 30}달 전';
    } else {
      return '${difference.inDays ~/ 365}년 전';
    }
  }

  String notiTypeToTitle(String notiType) {
    switch (notiType) {
      case 'CONTENT':
        return '콘텐츠 오픈';
      case 'GUIDE':
        return '모임 안내';
      case 'OPEN':
        return '모임 오픈';
      default:
        return '';
    }
  }

  String notiTypeToIcon(String notiType) {
    switch (notiType) {
      case 'CONTENT':
        return '💌';
      case 'GUIDE':
        return '📢';
      case 'OPEN':
        return '🎉';
      default:
        return '';
    }
  }

  @override
  Widget build(BuildContext context) {
    print(targetNotification.readAt);
    return GestureDetector(
      onTap: () {
        onTap();
      },
      child: Stack(
        children: [
          Container(
            height: 86,
            padding: EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border.all(color: Color(0xFFE0E0E0)),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  notiTypeToIcon(targetNotification.notiType),
                  style:
                      TextStyle(fontSize: 16, height: 1, letterSpacing: -0.25),
                ),
                SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            notiTypeToTitle(targetNotification.notiType),
                            style: TextStyle(
                              fontFamily: 'Pretendard',
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                              height: 1,
                              letterSpacing: -0.25,
                              color: Color(0xFF757575),
                            ),
                          ),
                          Text(
                            changeToTime(targetNotification.createdAt!),
                            style: TextStyle(
                              fontFamily: 'Pretendard',
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                              height: 1,
                              letterSpacing: -0.25,
                              color: Color(0xFFBDBDBD),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 10),
                      Text(
                        targetNotification.content,
                        style: TextStyle(
                          fontFamily: 'Pretendard',
                          fontSize: 15,
                          fontWeight: FontWeight.w500,
                          height: 20 / 15,
                          letterSpacing: -0.25,
                          color: Color(0xFF262627),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          if (targetNotification.readAt == null)
            Positioned(
              right: 18.0,
              top: 12.0,
              child: Container(
                width: 6,
                height: 6,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Color(0xFFF33838),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
