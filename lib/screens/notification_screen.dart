import 'package:flutter/material.dart';
import '../components/custom_bottom_bar.dart';
import './home_screen.dart';

class NotificationScreen extends StatefulWidget {
  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  int _currentIndex = -1;

  void _onTabTapped(int index) {
    if (index == 0) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => HomeScreen()),
      );
    }
    setState(() {
      _currentIndex = index;
    });
  }

  final List<NotificationItem> notifications = [
    NotificationItem(
      icon: "💌",
      title: "콘텐츠 제공",
      message: "포춘 쿠키 메시지를 확인하세요",
      time: "방금 전",
      isNew: true,
    ),
    NotificationItem(
      icon: "📢",
      title: "모임 안내",
      message: "모임 세부 정보를 확인하세요",
      time: "1일 전",
      isNew: false,
    ),
    NotificationItem(
      icon: "🎉",
      title: "모임 오픈",
      message: "이번주 신규 모임을 신청하세요!",
      time: "4일 전",
      isNew: false,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        title: Text(
          "알림",
          style: TextStyle(
            fontFamily: 'Pretendard',
            fontSize: 16,
            fontWeight: FontWeight.w600,
            height: 22 / 16,
            color: Colors.black,
          ),
        ),
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios, color: Color(0xFF262627)),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Padding(
        padding: EdgeInsets.only(top: 20),
        child: ListView.separated(
          padding: EdgeInsets.symmetric(horizontal: 20),
          itemCount: notifications.length,
          separatorBuilder: (context, index) => SizedBox(height: 20),
          itemBuilder: (context, index) {
            return NotificationCard(notification: notifications[index]);
          },
        ),
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.3),
              blurRadius: 1,
              offset: Offset(0, -1),
            ),
          ],
        ),
        child: CustomBottomBar(
          currentIndex: _currentIndex,
          // onTap: _onTabTapped,
        ),
      ),
    );
  }
}

class NotificationCard extends StatelessWidget {
  final NotificationItem notification;

  const NotificationCard({required this.notification});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 86,
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: Color(0xFFE0E0E0)),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Stack(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                notification.icon,
                style: TextStyle(fontSize: 16, height: 1, letterSpacing: -0.25),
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
                          notification.title,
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
                          notification.time,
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
                      notification.message,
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
          if (notification.isNew)
            Positioned(
              right: 0,
              top: -6,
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

class NotificationItem {
  final String icon;
  final String title;
  final String message;
  final String time;
  final bool isNew;

  NotificationItem({
    required this.icon,
    required this.title,
    required this.message,
    required this.time,
    required this.isNew,
  });
}
