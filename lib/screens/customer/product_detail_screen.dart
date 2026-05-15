import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_theme.dart';
import '../../models/product.dart';
import '../../providers/cart_provider.dart';
import '../../providers/language_provider.dart';
import '../../widgets/badge_widget.dart';
import '../../widgets/bottom_nav_bar.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

class ProductDetailScreen extends StatefulWidget {
  const ProductDetailScreen({super.key});

  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen> {
  bool _isLiked = false;

  void _snack(BuildContext context, String msg) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Text(msg, style: TextStyle(color: AppColors.snackText)),
      backgroundColor: AppColors.snackBg,
      duration: const Duration(seconds: 1),
      behavior: SnackBarBehavior.floating,
      margin: const EdgeInsets.only(bottom: 90, left: 14, right: 14),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
    ));
  }

  @override
  Widget build(BuildContext context) {
    final product = SampleProducts.nearby[0];
    final cart   = context.read<CartProvider>();
    final lang   = context.watch<LanguageProvider>();

    return Scaffold(
      backgroundColor: AppColors.bg,
      body: SafeArea(
        child: Column(
          children: [
            // ── App bar ───────────────────────────────────
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
              child: Row(children: [
                GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: Icon(LucideIcons.chevronLeft, color: AppColors.grey, size: 28),
                ),
                const SizedBox(width: 6),
                Text(lang.t('product_detail'),
                    style: AppTheme.bodyLG.copyWith(fontWeight: FontWeight.w600)),
                const Spacer(),
                GestureDetector(
                  onTap: () {
                    setState(() => _isLiked = !_isLiked);
                    _snack(context, _isLiked ? 'Added to saved products' : 'Removed from saved products');
                  },
                  child: Icon(
                    _isLiked ? LucideIcons.heart : LucideIcons.heart, // Ideally we would use a filled heart icon for active state
                    size: 20,
                    color: _isLiked ? AppColors.red : AppColors.grey,
                  ),
                ),
              ]),
            ),

            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // ── Product image ─────────────────────
                    Container(
                      height: 120, width: double.infinity,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(16),
                        gradient: const LinearGradient(
                          colors: [Color(0xFF1a2e0a), Color(0xFF0d1a06)],
                        ),
                        border: Border.all(color: AppColors.greenAlpha(0.1)),
                      ),
                      child: Center(
                        child: Text(product.emoji,
                            style: const TextStyle(fontSize: 60)),
                      ),
                    ),
                    const SizedBox(height: 12),

                    // ── Name + badge ──────────────────────
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(child: Text(product.name, style: AppTheme.headingSM)),
                        BadgeWidget(status: product.stockStatus),
                      ],
                    ),
                    const SizedBox(height: 6),

                    // ── Price ─────────────────────────────
                    Row(children: [
                      Text('₹${product.price.toInt()}',
                          style: AppTheme.headingLG.copyWith(
                              color: AppColors.green, fontWeight: FontWeight.w700)),
                      Text(' /${product.unit}',
                          style: AppTheme.bodyMD.copyWith(color: AppColors.grey)),
                    ]),
                    const SizedBox(height: 4),
                    Text(lang.t('min_order'), style: AppTheme.bodyXS),
                    const SizedBox(height: 12),

                    // ── Store card ────────────────────────
                    _card([
                      Row(children: [
                        const Icon(LucideIcons.store, size: 16),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                            Text('Ramesh Organic Farm',
                                style: AppTheme.bodyMD.copyWith(fontWeight: FontWeight.w600)),
                            Row(children: [
                              const Icon(LucideIcons.mapPin, size: 12),
                              const SizedBox(width: 4),
                              Text('Kothrud, Pune · 2.3 km away',
                                  style: AppTheme.bodyXS),
                            ]),
                          ]),
                        ),
                        Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
                          Row(children: [
                            const Icon(LucideIcons.star, size: 12, color: AppColors.amber),
                            const SizedBox(width: 4),
                            Text('4.5', style: AppTheme.bodyXS.copyWith(color: AppColors.amber)),
                          ]),
                          Text('128 reviews', style: AppTheme.tiny),
                        ]),
                      ]),
                      Divider(color: AppColors.border, height: 20),
                      // Hyperlocal delivery badges
                      Row(children: [
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                          decoration: BoxDecoration(
                            color: AppColors.greenAlpha(0.1),
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(color: AppColors.greenAlpha(0.3)),
                          ),
                          child: Row(children: [
                            Icon(LucideIcons.mapPin, size: 10, color: AppColors.green),
                            const SizedBox(width: 4),
                            Text('2.3 km', style: AppTheme.tiny.copyWith(
                              color: AppColors.green, fontWeight: FontWeight.w600, fontSize: 9)),
                          ]),
                        ),
                        const SizedBox(width: 6),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                          decoration: BoxDecoration(
                            color: AppColors.tealAlpha(0.1),
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(color: AppColors.tealAlpha(0.3)),
                          ),
                          child: Row(children: [
                            Icon(LucideIcons.clock, size: 10, color: AppColors.teal),
                            const SizedBox(width: 4),
                            Text('~25 min', style: AppTheme.tiny.copyWith(
                              color: AppColors.teal, fontWeight: FontWeight.w600, fontSize: 9)),
                          ]),
                        ),
                        const SizedBox(width: 6),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                          decoration: BoxDecoration(
                            color: AppColors.greenAlpha(0.08),
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(color: AppColors.greenAlpha(0.2)),
                          ),
                          child: Row(children: [
                            Icon(LucideIcons.zap, size: 10, color: AppColors.green),
                            const SizedBox(width: 4),
                            Text('Nearby', style: AppTheme.tiny.copyWith(
                              color: AppColors.green, fontWeight: FontWeight.w600, fontSize: 9)),
                          ]),
                        ),
                      ]),
                      const SizedBox(height: 10),
                      Row(children: [
                        Row(children: [
                          const Icon(LucideIcons.truck, size: 12),
                          const SizedBox(width: 4),
                          Text(lang.t('delivery_available'), style: AppTheme.bodyXS),
                        ]),
                        const Spacer(),
                        GestureDetector(
                          onTap: () => _snack(context, lang.t('coming_soon')),
                          child: Row(children: [
                            Icon(LucideIcons.phone, size: 12, color: AppColors.teal),
                            const SizedBox(width: 4),
                            Text(lang.t('call_seller'),
                                style: AppTheme.bodyXS.copyWith(color: AppColors.teal)),
                          ]),
                        ),
                      ]),
                    ]),
                    const SizedBox(height: 10),

                    // ── About card ────────────────────────
                    _card([
                      Text(lang.t('about'), style: AppTheme.label),
                      const SizedBox(height: 8),
                      Text(product.description,
                          style: AppTheme.bodySM.copyWith(height: 1.7)),
                    ]),
                    const SizedBox(height: 10),

                    // ── Availability card ─────────────────
                    _card([
                      Text(lang.t('availability'), style: AppTheme.label),
                      const SizedBox(height: 8),
                      Row(children: [
                        _availOpt(LucideIcons.truck,
                            lang.t('online_delivery_chip'), true),
                        const SizedBox(width: 8),
                        _availOpt(LucideIcons.store,
                            lang.t('visit_store_chip'), false),
                      ]),
                    ]),
                    const SizedBox(height: 12),

                    // ── Action buttons ────────────────────
                    Row(children: [
                      Expanded(
                        child: GestureDetector(
                          onTap: () {
                            cart.addProduct(product);
                            _snack(context,
                                '${product.name} ${lang.t('added_to_cart')}');
                          },
                          child: Container(
                            padding: const EdgeInsets.symmetric(vertical: 11),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(13),
                              border: Border.all(color: AppColors.green, width: 1.5),
                            ),
                            child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                              Icon(LucideIcons.shoppingCart, size: 14, color: AppColors.green),
                              const SizedBox(width: 6),
                              Text(lang.t('add_to_cart'),
                                  style: AppTheme.bodySM.copyWith(
                                      color: AppColors.green,
                                      fontWeight: FontWeight.w600)),
                            ]),
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: GestureDetector(
                          onTap: () {
                            cart.addProduct(product);
                            Navigator.pushNamed(context, '/checkout');
                          },
                          child: Container(
                            padding: const EdgeInsets.symmetric(vertical: 11),
                            decoration: BoxDecoration(
                              color: AppColors.green,
                              borderRadius: BorderRadius.circular(13),
                              boxShadow: [
                                BoxShadow(
                                  color: AppColors.greenAlpha(0.3),
                                  blurRadius: 16, offset: const Offset(0, 4),
                                ),
                              ],
                            ),
                            child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                              const Icon(LucideIcons.zap, size: 14, color: Colors.black),
                              const SizedBox(width: 6),
                              Text(lang.t('buy_now'),
                                  style: AppTheme.bodySM.copyWith(
                                      color: Colors.black,
                                      fontWeight: FontWeight.w600)),
                            ]),
                          ),
                        ),
                      ),
                    ]),
                    const SizedBox(height: 14),
                  ],
                ),
              ),
            ),

            BottomNavBar(
              currentIndex: 1,
              onTap: (i) {
                if (i == 0) Navigator.pushReplacementNamed(context, '/customer_home');
                if (i == 2) Navigator.pushNamed(context, '/cart');
                if (i == 3) Navigator.pushNamed(context, '/notifications');
                if (i == 4) Navigator.pushNamed(context, '/profile');
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _card(List<Widget> children) => Container(
    width: double.infinity, padding: const EdgeInsets.all(14),
    decoration: BoxDecoration(
      color: AppColors.card,
      borderRadius: BorderRadius.circular(16),
      border: Border.all(color: AppColors.border),
    ),
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: children),
  );

  Widget _availOpt(IconData iconData, String label, bool active) => Expanded(
    child: Container(
      padding: const EdgeInsets.symmetric(vertical: 8),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: active ? AppColors.greenAlpha(0.4) : AppColors.border,
        ),
        color: active ? AppColors.greenAlpha(0.06) : null,
      ),
      child: Column(children: [
        Icon(iconData, size: 14, color: active ? AppColors.green : AppColors.grey),
        const SizedBox(height: 2),
        Text(label,
            style: AppTheme.tiny.copyWith(
              color: active ? AppColors.green : AppColors.grey,
              fontWeight: active ? FontWeight.w600 : FontWeight.w400,
              fontSize: 9,
            )),
      ]),
    ),
  );
}
