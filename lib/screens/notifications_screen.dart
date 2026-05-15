import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import '../models/notification_item.dart';
import '../widgets/bottom_nav_bar.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:provider/provider.dart';
import '../providers/language_provider.dart';

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});
  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  bool _showAll = true;
  bool _allRead = false;

  @override
  Widget build(BuildContext context) {
    final lang = context.watch<LanguageProvider>();

    final items = _allRead
        ? SampleNotifications.all.map((n) => NotificationItem(
              title: n.title, body: n.body, timeAgo: n.timeAgo,
              isRead: true, iconData: n.iconData, type: n.type,
            )).toList()
        : SampleNotifications.all;

    final filtered = _showAll ? items : items.where((n) => !n.isRead).toList();
    final unreadCount = items.where((n) => !n.isRead).length;

    return Scaffold(
      backgroundColor: AppColors.bg,
      body: SafeArea(child: Column(children: [
        // ── App bar ─────────────────────────────────────
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
          child: Row(children: [
            GestureDetector(
              onTap: () => Navigator.pop(context),
              child: Icon(LucideIcons.chevronLeft, color: AppColors.grey, size: 28),
            ),
            const SizedBox(width: 6),
            Text(lang.t('notifications'),
                style: AppTheme.bodyLG.copyWith(fontWeight: FontWeight.w600)),
            const Spacer(),
            GestureDetector(
              onTap: () => setState(() => _allRead = true),
              child: Text(lang.t('mark_all_read'),
                  style: AppTheme.bodyXS.copyWith(color: AppColors.green)),
            ),
          ]),
        ),

        // ── Filter tabs ──────────────────────────────────
        Padding(
          padding: const EdgeInsets.fromLTRB(14, 0, 14, 8),
          child: Row(children: [
            _tab(lang.t('all'), true, () => setState(() => _showAll = true)),
            const SizedBox(width: 8),
            _tab('${lang.t('unread')} ($unreadCount)',
                false, () => setState(() => _showAll = false)),
          ]),
        ),

        // ── List ─────────────────────────────────────────
        Expanded(child: filtered.isEmpty
            ? Center(
                child: Column(mainAxisSize: MainAxisSize.min, children: [
                  Icon(LucideIcons.bellOff, size: 40, color: AppColors.greyDim),
                  const SizedBox(height: 12),
                  Text(lang.t('all'), style: AppTheme.bodySM),
                ]),
              )
            : ListView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 14),
                itemCount: filtered.length,
                itemBuilder: (_, i) => _NotifCard(notif: filtered[i]),
              )),

        BottomNavBar(
          currentIndex: 3,
          onTap: (i) {
            if (i == 0) Navigator.pushReplacementNamed(context, '/customer_home');
            if (i == 1) Navigator.pushNamed(context, '/search');
            if (i == 2) Navigator.pushNamed(context, '/cart');
            if (i == 4) Navigator.pushNamed(context, '/profile');
          },
        ),
      ])),
    );
  }

  Widget _tab(String label, bool isAll, VoidCallback onTap) {
    final active = isAll == _showAll;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          color: active ? AppColors.greenAlpha(0.1) : AppColors.card,
          border: Border.all(
              color: active ? AppColors.greenAlpha(0.4) : AppColors.border),
        ),
        child: Text(label,
            style: AppTheme.bodyXS.copyWith(
                color: active ? AppColors.green : AppColors.greyDim)),
      ),
    );
  }
}

class _NotifCard extends StatelessWidget {
  final NotificationItem notif;
  const _NotifCard({required this.notif});

  Color get _accentColor => switch (notif.type) {
        NotifType.order    => AppColors.green,
        NotifType.alert    => AppColors.amber,
        NotifType.promo    => AppColors.teal,
        NotifType.delivery => AppColors.grey,
        NotifType.info     => AppColors.grey,
      };

  @override
  Widget build(BuildContext context) {
    return Opacity(
      opacity: notif.isRead ? 0.65 : 1.0,
      child: Container(
        margin: const EdgeInsets.only(bottom: 8),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: AppColors.card,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: notif.isRead
                ? AppColors.border
                : _accentColor.withAlpha(51),
          ),
        ),
        child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Container(
            width: 36, height: 36,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              color: notif.isRead
                  ? AppColors.cardHi
                  : _accentColor.withAlpha(26),
            ),
            child: Center(
              child: Icon(notif.iconData,
                  size: 16,
                  color: notif.isRead ? AppColors.grey : _accentColor),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(notif.title,
                  style: AppTheme.bodySM.copyWith(
                      color: AppColors.white, fontWeight: FontWeight.w600)),
              const SizedBox(height: 3),
              Text(notif.body, style: AppTheme.bodyXS.copyWith(height: 1.5)),
              const SizedBox(height: 4),
              Text(notif.timeAgo, style: AppTheme.tiny.copyWith(fontSize: 9)),
            ]),
          ),
          if (!notif.isRead) ...[
            const SizedBox(width: 8),
            Container(
              width: 6, height: 6, margin: const EdgeInsets.only(top: 5),
              decoration: BoxDecoration(
                shape: BoxShape.circle, color: AppColors.green,
                boxShadow: [BoxShadow(color: AppColors.greenAlpha(0.6), blurRadius: 6)],
              ),
            ),
          ],
        ]),
      ),
    );
  }
}
