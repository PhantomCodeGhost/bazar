import 'package:flutter/material.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_theme.dart';
import '../../widgets/bottom_nav_bar.dart';
import '../../widgets/stat_card.dart';
import '../../widgets/toggle_row.dart';
import '../../widgets/badge_widget.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:provider/provider.dart';
import '../../providers/language_provider.dart';

class RetailerDashboard extends StatefulWidget {
  const RetailerDashboard({super.key});
  @override
  State<RetailerDashboard> createState() => _RetailerDashboardState();
}

class _RetailerDashboardState extends State<RetailerDashboard> {
  bool _storeOnline = true;

  void _onNav(int i) {
    switch (i) {
      case 1: Navigator.pushNamed(context, '/manage_orders'); break;
      case 2: Navigator.pushNamed(context, '/add_product'); break;
      case 4: Navigator.pushNamed(context, '/profile'); break;
    }
  }

  void _snack(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Text(msg, style: TextStyle(color: AppColors.snackText)),
      backgroundColor: AppColors.snackBg,
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
    ));
  }

  @override
  Widget build(BuildContext context) {
    final lang = context.watch<LanguageProvider>();
    return Scaffold(
      backgroundColor: AppColors.bg,
      body: SafeArea(child: Column(children: [
        // ── Home bar ──────────────────────────────────────
        Padding(
          padding: const EdgeInsets.fromLTRB(14, 8, 14, 6),
          child: Row(children: [
            Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(lang.t('namaste'),
                  style: AppTheme.bodyXS.copyWith(fontSize: 10)),
              const SizedBox(height: 2),
              Text('Ramesh Organic Farm',
                  style: AppTheme.bodyMD.copyWith(fontWeight: FontWeight.w600, fontSize: 11)),
            ])),
            GestureDetector(
              onTap: () => _snack(lang.t('analytics_soon')),
              child: _iconBtn(LucideIcons.activity),
            ),
            const SizedBox(width: 10),
            // ── FIX: proper decoration wrapping border + boxShadow ──
            GestureDetector(
              onTap: () => Navigator.pushNamed(context, '/notifications'),
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  _iconBtn(LucideIcons.bell),
                  Positioned(
                    top: -2, right: -2,
                    child: Container(
                      width: 8, height: 8,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: AppColors.green,
                        border: Border.all(color: AppColors.bg, width: 1.5),
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.greenAlpha(0.5),
                            blurRadius: 4,
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ]),
        ),

        // ── Content ───────────────────────────────────────
        Expanded(child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 14),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [

            // Stats row
            Row(children: [
              StatCard(value: '14', label: 'PRODUCTS', color: AppColors.green),
              const SizedBox(width: 8),
              StatCard(value: '5',  label: 'ORDERS',   color: AppColors.amber),
              const SizedBox(width: 8),
              StatCard(value: '₹2.8k', label: 'REVENUE', color: AppColors.teal),
            ]),
            const SizedBox(height: 12),

            // Pending orders alert banner
            GestureDetector(
              onTap: () => Navigator.pushNamed(context, '/manage_orders'),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(13),
                  color: AppColors.amberAlpha(0.08),
                  border: Border.all(color: AppColors.amberAlpha(0.3)),
                ),
                child: Row(children: [
                  const Icon(LucideIcons.zap, size: 16, color: AppColors.amber),
                  const SizedBox(width: 10),
                  Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text('3 ${lang.t('pending_orders')}',
                        style: AppTheme.bodySM.copyWith(color: AppColors.amber, fontWeight: FontWeight.w600)),
                    Text(lang.t('respond_before'),
                        style: AppTheme.tiny.copyWith(color: AppColors.grey, fontSize: 9.5)),
                  ])),
                  Text(lang.t('view_orders'),
                      style: AppTheme.bodyXS.copyWith(color: AppColors.amber)),
                ]),
              ),
            ),
            const SizedBox(height: 10),

            // Store online toggle
            ToggleRow(
              iconData: LucideIcons.store,
              label: lang.t('store_online'),
              subtitle: lang.t('accepting_orders'),
              isOn: _storeOnline,
              onChanged: (v) => setState(() => _storeOnline = v),
            ),
            const SizedBox(height: 4),

            // Quick actions
            Text(lang.t('quick_actions'), style: AppTheme.label),
            const SizedBox(height: 8),
            Row(children: [
              _quickAction(LucideIcons.plus,     lang.t('add_product_action'), true,
                  () => Navigator.pushNamed(context, '/add_product')),
              const SizedBox(width: 8),
              _quickAction(LucideIcons.package,  lang.t('orders_action'),      false,
                  () => Navigator.pushNamed(context, '/manage_orders')),
              const SizedBox(width: 8),
              _quickAction(LucideIcons.activity, lang.t('analytics_action'),   false,
                  () => _snack(lang.t('analytics_soon'))),
            ]),
            const SizedBox(height: 12),

            // Recent orders
            Text(lang.t('recent_orders'), style: AppTheme.label),
            const SizedBox(height: 8),
            _orderCard('#BO-0481', lang.t('pending_tab'), AppColors.amber,
                '3 items · ₹145 · Priya S.'),
            _orderCard('#BO-0479', lang.t('done_tab'), AppColors.green,
                '1 item · ₹80 · Suresh K.'),
            const SizedBox(height: 16),
          ]),
        )),

        BottomNavBar(currentIndex: 0, isRetailer: true, onTap: _onNav),
      ])),
    );
  }

  Widget _iconBtn(IconData iconData) => Container(
    width: 32, height: 32,
    decoration: BoxDecoration(
      color: AppColors.card,
      borderRadius: BorderRadius.circular(10),
      border: Border.all(color: AppColors.border),
    ),
    child: Center(child: Icon(iconData, size: 16, color: AppColors.white)),
  );

  Widget _quickAction(IconData iconData, String label, bool highlight, VoidCallback onTap) =>
    Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            color: AppColors.card, borderRadius: BorderRadius.circular(14),
            border: Border.all(color: highlight ? AppColors.greenAlpha(0.3) : AppColors.border),
          ),
          child: Column(children: [
            Icon(iconData, size: 20, color: highlight ? AppColors.green : AppColors.white),
            const SizedBox(height: 4),
            Text(label,
              style: AppTheme.tiny.copyWith(
                color: highlight ? AppColors.green : AppColors.grey,
                letterSpacing: 0.5, fontSize: 9,
              )),
          ]),
        ),
      ),
    );

  Widget _orderCard(String id, String status, Color color, String meta) =>
    Container(
      margin: const EdgeInsets.only(bottom: 8), padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.card, borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          Expanded(child: Text(id,
              style: AppTheme.bodySM.copyWith(color: AppColors.white, fontWeight: FontWeight.w600))),
          StatusBadge(label: status, color: color),
        ]),
        const SizedBox(height: 6),
        Text(meta, style: AppTheme.bodyXS),
      ]),
    );
}
