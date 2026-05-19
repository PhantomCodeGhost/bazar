import 'package:flutter/material.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_theme.dart';
import '../../widgets/bottom_nav_bar.dart';
import '../../widgets/entrance_animation.dart';
import '../../widgets/stat_card.dart';
import '../../widgets/toggle_row.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:provider/provider.dart';
import '../../providers/language_provider.dart';
import '../../providers/product_provider.dart';
import '../../providers/auth_provider.dart';
import '../../widgets/product_card.dart';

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
      case 3: Navigator.pushNamed(context, '/transaction_history'); break;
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
    final auth = context.watch<AuthProvider>();
    final productProvider = context.watch<ProductProvider>();
    final myProducts = productProvider.getProductsByStore(auth.storeName);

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
              Text(auth.storeName,
                  style: AppTheme.bodyMD.copyWith(fontWeight: FontWeight.w600, fontSize: 11)),
            ])),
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
              Expanded(child: EntranceAnimation(delay: const Duration(milliseconds: 100), offset: const Offset(0, 0.2), child: StatCard(value: '${myProducts.length}', label: 'PRODUCTS', color: AppColors.green))),
              const SizedBox(width: 8),
              Expanded(child: EntranceAnimation(delay: const Duration(milliseconds: 200), offset: const Offset(0, 0.2), child: StatCard(value: '5',  label: 'ORDERS',   color: AppColors.amber))),
              const SizedBox(width: 8),
              Expanded(child: EntranceAnimation(delay: const Duration(milliseconds: 300), offset: const Offset(0, 0.2), child: StatCard(value: '₹2.8k', label: 'REVENUE', color: AppColors.teal))),
            ]),
            const SizedBox(height: 12),

            // Pending orders alert banner
            EntranceAnimation(
              delay: const Duration(milliseconds: 400),
              offset: const Offset(0, 0.1),
              child: GestureDetector(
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
            ),
            const SizedBox(height: 10),

            // Store online toggle
            EntranceAnimation(
              delay: const Duration(milliseconds: 500),
              offset: const Offset(0, 0.1),
              child: ToggleRow(
                iconData: LucideIcons.store,
                label: lang.t('store_online'),
                subtitle: lang.t('accepting_orders'),
                isOn: _storeOnline,
                onChanged: (v) => setState(() => _storeOnline = v),
              ),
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
            ]),
            const SizedBox(height: 12),

            // My Products
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('My Products', style: AppTheme.label),
                Text('${myProducts.length} items', style: AppTheme.tiny.copyWith(color: AppColors.grey)),
              ],
            ),
            const SizedBox(height: 8),
            if (myProducts.isEmpty)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 20),
                child: Center(
                  child: Text('No products added yet', style: AppTheme.bodySM.copyWith(color: AppColors.grey)),
                ),
              )
            else
              ...List.generate(myProducts.length, (i) {
                final p = myProducts[i];
                return EntranceAnimation(
                  delay: Duration(milliseconds: 600 + (i * 100)),
                  offset: const Offset(0, 0.1),
                  child: Dismissible(
                    key: Key(p.id),
                    direction: DismissDirection.endToStart,
                    background: Container(
                      margin: const EdgeInsets.only(bottom: 12),
                      padding: const EdgeInsets.only(right: 20),
                      decoration: BoxDecoration(
                        color: AppColors.red.withAlpha(38),
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: AppColors.red.withAlpha(77)),
                      ),
                      alignment: Alignment.centerRight,
                      child: const Icon(LucideIcons.trash2, color: AppColors.red),
                    ),
                    onDismissed: (dir) {
                      productProvider.removeProduct(p.id);
                      _snack('${p.name} removed');
                    },
                    child: Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: ProductCard(
                        product: p,
                        showRating: true,
                        onTap: () => Navigator.pushNamed(context, '/add_product'),
                      ),
                    ),
                  ),
                );
              }),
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

}
