import 'package:flutter/widgets.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

enum NotifType { order, alert, promo, delivery, info }

class NotificationItem {
  final String title;
  final String body;
  final String timeAgo;
  final bool isRead;
  final IconData iconData;
  final NotifType type;

  const NotificationItem({
    required this.title,
    required this.body,
    required this.timeAgo,
    this.isRead = false,
    required this.iconData,
    required this.type,
  });
}

class SampleNotifications {
  SampleNotifications._();

  static const List<NotificationItem> all = [
    NotificationItem(
      title: 'Order Confirmed!',
      body: 'Your order #BO-0483 from Ramesh Farm is confirmed. Est. delivery: 2-4 hrs',
      timeAgo: '2 min ago', iconData: LucideIcons.shoppingCart,
      type: NotifType.order,
    ),
    NotificationItem(
      title: 'Low Stock Alert',
      body: 'Red Onions at Singh Store – only 5kg left! Order soon',
      timeAgo: '18 min ago', iconData: LucideIcons.zap,
      type: NotifType.alert,
    ),
    NotificationItem(
      title: 'Fresh Harvest Sale!',
      body: '30% off on all vegetables today only. Shop before 6 PM',
      timeAgo: '1 hr ago', iconData: LucideIcons.partyPopper,
      type: NotifType.promo,
    ),
    NotificationItem(
      title: 'Order Delivered',
      body: '#BO-0479 was delivered successfully',
      timeAgo: 'Yesterday', iconData: LucideIcons.package,
      type: NotifType.delivery, isRead: true,
    ),
    NotificationItem(
      title: 'New Farmer Listed',
      body: 'Sharma Agro joined near you with fresh wheat & maize',
      timeAgo: '2 days ago', iconData: LucideIcons.leaf,
      type: NotifType.info, isRead: true,
    ),
  ];
}
