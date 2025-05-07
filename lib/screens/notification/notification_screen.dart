import 'package:babhankki_app/components/custom_bottom_bar.dart';
import 'package:babhankki_app/screens/notification/components/card.dart';
import 'package:babhankki_app/services/notification/dto/notification_response.dart'
    as notification;
import 'package:babhankki_app/services/notification/notification_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class NotificationScreen extends ConsumerStatefulWidget {
  @override
  ConsumerState<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends ConsumerState<NotificationScreen> {
  int _currentIndex = -1;

  List<notification.Notification> notifications = [];

  @override
  void initState() {
    super.initState();
    _fetchNotifications();
  }

  Future<void> _fetchNotifications() async {
    final notificationService = ref.read(notificationServiceProvider);
    // page, size
    final notificationResponse = await notificationService.getNotifications();
    setState(() {
      notifications = notificationResponse.data.notifications;
      print('알림 목록 : $notifications');
    });
  }

  Future<void> _readNotification(int id) async {
    final notificationService = ref.read(notificationServiceProvider);
    try {
      await notificationService.readNotification(id);
    } catch (e) {
      print(e);
    }
    setState(() {
      notifications = notifications.map((notification) {
        if (notification.id == id) {
          return notification.copyWith(readAt: DateTime.now());
        }
        return notification;
      }).toList();
    });
  }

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
            return NotificationCard(
              targetNotification: notifications[index],
              onTap: () {
                if (mounted) {
                  _readNotification(notifications[index].id).then((value) {
                    context.go(notifications[index].link);
                  });
                }
              },
            );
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
        ),
      ),
    );
  }
}
