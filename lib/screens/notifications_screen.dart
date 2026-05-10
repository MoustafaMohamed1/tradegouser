import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';

class NotificationsScreen extends StatefulWidget {
  final bool isRTL;

  const NotificationsScreen({super.key, required this.isRTL});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  List<NotificationItem> _notifications = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadNotifications();
  }

  void _loadNotifications() {
    Future.delayed(const Duration(milliseconds: 500), () {
      setState(() {
        _notifications = [
          NotificationItem(
            id: '1',
            title: 'طلب جديد #ORD-12345',
            message:
                'تم تأكيد طلبك بنجاح. يمكنك تتبع الطلب من خلال قسم الطلبات.',
            time: 'منذ 5 دقائق',
            type: NotificationType.order,
            isRead: false,
          ),
          NotificationItem(
            id: '2',
            title: 'تم التقييم',
            message: 'قام أحمد بتقييم خدمتك بـ 5 نجوم. شكراً لك!',
            time: 'منذ ساعة',
            type: NotificationType.rating,
            isRead: false,
          ),
          NotificationItem(
            id: '3',
            title: 'عرض خاص',
            message: 'خصم 20% على جميع المنتجات. العرض ساري لمدة 24 ساعة.',
            time: 'منذ 3 ساعات',
            type: NotificationType.promo,
            isRead: true,
          ),
          NotificationItem(
            id: '4',
            title: 'تحديث التطبيق',
            message:
                'يتوفر تحديث جديد للتطبيق. قم بالتحديث للاستمتاع بالمميزات الجديدة.',
            time: 'منذ يوم',
            type: NotificationType.system,
            isRead: true,
          ),
          NotificationItem(
            id: '5',
            title: 'تنبيه',
            message: 'رصيد محفظتك منخفض. يرجى الشحن لتجنب انقطاع الخدمة.',
            time: 'منذ يومين',
            type: NotificationType.alert,
            isRead: true,
          ),
        ];
        _isLoading = false;
      });
    });
  }

  void _markAsRead(String id) {
    setState(() {
      final index = _notifications.indexWhere((n) => n.id == id);
      if (index != -1) {
        _notifications[index].isRead = true;
      }
    });
  }

  void _markAllAsRead() {
    setState(() {
      for (var notification in _notifications) {
        notification.isRead = true;
      }
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          widget.isRTL ? 'تم تحديد الكل كمقروء' : 'Marked all as read',
        ),
        duration: const Duration(seconds: 1),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      appBar: AppBar(
        backgroundColor: AppColors.darkBlue,
        elevation: 0,
        leading: IconButton(
          icon: Icon(
            widget.isRTL ? Icons.arrow_forward : Icons.arrow_back,
            color: Colors.white,
          ),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          widget.isRTL ? 'الإشعارات' : 'Notifications',
          style: const TextStyle(color: Colors.white),
        ),
        centerTitle: true,
        actions: [
          if (_notifications.isNotEmpty)
            TextButton(
              onPressed: _markAllAsRead,
              child: Text(
                widget.isRTL ? 'تحديد الكل كمقروء' : 'Mark all as read',
                style: TextStyle(color: AppColors.primaryOrange),
              ),
            ),
        ],
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _notifications.isEmpty
          ? _buildEmptyState()
          : ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: _notifications.length,
              itemBuilder: (context, index) {
                return _buildNotificationCard(_notifications[index]);
              },
            ),
    );
  }

  Widget _buildNotificationCard(NotificationItem notification) {
    Color getIconColor() {
      switch (notification.type) {
        case NotificationType.order:
          return AppColors.primaryOrange;
        case NotificationType.rating:
          return Colors.amber;
        case NotificationType.promo:
          return Colors.purple;
        case NotificationType.alert:
          return Colors.red;
        case NotificationType.system:
          return Colors.blue;
      }
    }

    IconData getIcon() {
      switch (notification.type) {
        case NotificationType.order:
          return Icons.shopping_bag;
        case NotificationType.rating:
          return Icons.star;
        case NotificationType.promo:
          return Icons.local_offer;
        case NotificationType.alert:
          return Icons.warning;
        case NotificationType.system:
          return Icons.settings;
      }
    }

    return GestureDetector(
      onTap: () => _markAsRead(notification.id),
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: notification.isRead ? Colors.white : Colors.blue.shade50,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.grey.shade200),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: getIconColor().withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(getIcon(), color: getIconColor(), size: 24),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          notification.title,
                          style: TextStyle(
                            fontWeight: notification.isRead
                                ? FontWeight.normal
                                : FontWeight.bold,
                            fontSize: 14,
                          ),
                        ),
                      ),
                      Text(
                        notification.time,
                        style: const TextStyle(
                          fontSize: 10,
                          color: AppColors.grayMedium,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    notification.message,
                    style: TextStyle(fontSize: 12, color: AppColors.grayDark),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
            if (!notification.isRead)
              Container(
                width: 8,
                height: 8,
                margin: const EdgeInsets.only(left: 8),
                decoration: const BoxDecoration(
                  color: AppColors.primaryOrange,
                  shape: BoxShape.circle,
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.notifications_none, size: 80, color: Colors.grey.shade300),
          const SizedBox(height: 16),
          Text(
            widget.isRTL ? 'لا توجد إشعارات' : 'No notifications',
            style: TextStyle(fontSize: 18, color: AppColors.grayMedium),
          ),
          const SizedBox(height: 8),
          Text(
            widget.isRTL
                ? 'ستظهر الإشعارات هنا عند استلامها'
                : 'Notifications will appear here when received',
            style: TextStyle(fontSize: 14, color: AppColors.grayMedium),
          ),
        ],
      ),
    );
  }
}

enum NotificationType { order, rating, promo, alert, system }

class NotificationItem {
  final String id;
  final String title;
  final String message;
  final String time;
  final NotificationType type;
  bool isRead;

  NotificationItem({
    required this.id,
    required this.title,
    required this.message,
    required this.time,
    required this.type,
    required this.isRead,
  });
}
