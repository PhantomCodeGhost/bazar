import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_theme.dart';
import '../../providers/cart_provider.dart';
import '../../providers/language_provider.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import '../../widgets/bottom_nav_bar.dart';
import '../../widgets/entrance_animation.dart';
import '../../widgets/primary_button.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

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
    final lang = context.watch<LanguageProvider>();
    return Scaffold(
      backgroundColor: AppColors.bg,
      body: SafeArea(
        child: Consumer<CartProvider>(
          builder: (_, cart, __) => Column(
            children: [
              // ── App bar ──────────────────────────────────
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                child: Row(children: [
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Icon(LucideIcons.chevronLeft, color: AppColors.grey, size: 28),
                  ),
                  const SizedBox(width: 6),
                  Text(lang.t('my_cart'),
                      style: AppTheme.bodyLG.copyWith(fontWeight: FontWeight.w600)),
                  const Spacer(),
                  GestureDetector(
                    onTap: cart.clear,
                    child: Text(lang.t('clear_all'),
                        style: AppTheme.bodyXS.copyWith(color: AppColors.red)),
                  ),
                ]),
              ),

              // ── Body ─────────────────────────────────────
              Expanded(
                child: cart.items.isEmpty
                    ? Center(
                        child: Column(mainAxisSize: MainAxisSize.min, children: [
                          Icon(LucideIcons.shoppingCart, size: 48, color: AppColors.greyDim),
                          const SizedBox(height: 16),
                          Text(lang.t('cart_empty'), style: AppTheme.headingXS),
                          const SizedBox(height: 6),
                          Text(lang.t('cart_empty_sub'), style: AppTheme.bodySM),
                          const SizedBox(height: 20),
                          SizedBox(
                            width: 160,
                            child: PrimaryButton(
                              label: lang.t('nav_browse'),
                              fontSize: 12,
                              onTap: () => Navigator.pushNamed(context, '/search'),
                            ),
                          ),
                        ]),
                      )
                    : SingleChildScrollView(
                        padding: const EdgeInsets.symmetric(horizontal: 14),
                        child: Column(children: [
                          ...List.generate(cart.items.length, (i) {
                            final item = cart.items[i];
                            return EntranceAnimation(
                              delay: Duration(milliseconds: 100 * i),
                              offset: const Offset(0, 0.1),
                              child: _CartItemCard(
                                emoji: item.product.emoji,
                                name: item.product.name,
                                store: item.product.storeName,
                                price: item.total,
                                qty: item.quantity,
                                gradientStart: item.product.gradientStart,
                                gradientEnd: item.product.gradientEnd,
                                onInc: () => cart.increment(i),
                                onDec: () => cart.decrement(i),
                                onRemove: () => cart.removeAt(i),
                              ),
                            );
                          }),
                          const SizedBox(height: 4),

                          // ── Promo code row ────────────────
                          GestureDetector(
                            onTap: () => _snack(context, lang.t('promo_applied')),
                            child: Container(
                              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
                              decoration: BoxDecoration(
                                color: AppColors.cardHi,
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(color: AppColors.border),
                              ),
                              child: Row(children: [
                                Icon(LucideIcons.tag, size: 16, color: AppColors.grey),
                                const SizedBox(width: 10),
                                Text(lang.t('promo_code'),
                                    style: AppTheme.bodyMD.copyWith(color: AppColors.grey)),
                                const Spacer(),
                                Text(lang.t('apply'),
                                    style: AppTheme.bodyXS.copyWith(
                                        color: AppColors.green,
                                        fontWeight: FontWeight.w600)),
                              ]),
                            ),
                          ),
                          const SizedBox(height: 10),

                          // ── Total card ────────────────────
                          Container(
                            padding: const EdgeInsets.all(14),
                            decoration: BoxDecoration(
                              color: AppColors.card,
                              borderRadius: BorderRadius.circular(16),
                              border: Border.all(color: AppColors.border),
                            ),
                            child: Column(children: [
                              _row('${lang.t('subtotal')} (${cart.itemCount} items)',
                                  '₹${cart.subtotal.toInt()}', false, lang),
                              const SizedBox(height: 8),
                              _row(lang.t('delivery_fee'),
                                  lang.t('delivery_fee_free'), true, lang),
                              Divider(color: AppColors.border, height: 20),
                              _row(lang.t('total'),
                                  '₹${cart.total.toInt()}', true, lang,
                                  isBold: true),
                            ]),
                          ),
                          const SizedBox(height: 60),
                        ]),
                      ),
              ),

              // ── Checkout button ───────────────────────────
              if (cart.items.isNotEmpty)
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: AppColors.bg,
                    border: Border(top: BorderSide(color: AppColors.border)),
                  ),
                  child: PrimaryButton(
                    label: lang.t('proceed_checkout'),
                    fontSize: 12,
                    onTap: () => Navigator.pushNamed(context, '/checkout'),
                  ),
                ),

              BottomNavBar(
                currentIndex: 2,
                onTap: (i) {
                  if (i == 0) Navigator.pushReplacementNamed(context, '/customer_home');
                  if (i == 1) Navigator.pushNamed(context, '/search');
                  if (i == 3) Navigator.pushNamed(context, '/order_tracking');
                  if (i == 4) Navigator.pushNamed(context, '/profile');
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _row(String label, String value, bool isGreen, LanguageProvider lang,
      {bool isBold = false}) {
    return Row(children: [
      Expanded(
          child: Text(label,
              style: isBold
                  ? AppTheme.bodyMD.copyWith(fontWeight: FontWeight.w600)
                  : AppTheme.bodySM)),
      Text(value,
          style: (isBold ? AppTheme.bodyLG : AppTheme.bodyMD).copyWith(
            color: isGreen ? AppColors.green : AppColors.white,
            fontWeight: isBold ? FontWeight.w700 : FontWeight.w600,
            fontSize: isBold ? 16 : 12,
          )),
    ]);
  }
}

Color _hex(String h) =>
    Color(int.parse('FF${h.replaceFirst('#', '')}', radix: 16));

class _CartItemCard extends StatelessWidget {
  final String emoji, name, store, gradientStart, gradientEnd;
  final double price;
  final int qty;
  final VoidCallback onInc, onDec, onRemove;

  const _CartItemCard({
    required this.emoji, required this.name, required this.store,
    required this.price, required this.qty,
    required this.onInc, required this.onDec, required this.onRemove,
    required this.gradientStart, required this.gradientEnd,
  });

  @override
  Widget build(BuildContext context) {
    return Dismissible(
      key: Key(name),
      direction: DismissDirection.endToStart,
      onDismissed: (_) => onRemove(),
      background: Container(
        margin: const EdgeInsets.only(bottom: 8),
        padding: const EdgeInsets.symmetric(horizontal: 20),
        decoration: BoxDecoration(
          color: AppColors.redAlpha(0.2),
          borderRadius: BorderRadius.circular(14),
        ),
        alignment: Alignment.centerRight,
        child: const Icon(LucideIcons.trash2, size: 24, color: Colors.white),
      ),
      child: Container(
        margin: const EdgeInsets.only(bottom: 8),
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: AppColors.card,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: AppColors.border),
        ),
        child: Row(children: [
          Container(
            width: 48, height: 48,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              gradient: LinearGradient(
                colors: [_hex(gradientStart), _hex(gradientEnd)],
              ),
            ),
            child: Center(child: Text(emoji, style: const TextStyle(fontSize: 22))),
          ),
          const SizedBox(width: 10),
          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(name, style: AppTheme.bodyMD.copyWith(fontWeight: FontWeight.w600)),
            const SizedBox(height: 2),
            Text(store, style: AppTheme.bodyXS),
            const SizedBox(height: 2),
            Text('₹${price.toInt()}',
                style: AppTheme.bodyMD.copyWith(color: AppColors.green, fontWeight: FontWeight.w700)),
          ])),
          Row(children: [
            _qtyBtn(LucideIcons.minus, onDec),
            const SizedBox(width: 8),
            Text('$qty', style: AppTheme.bodyMD.copyWith(fontWeight: FontWeight.w600)),
            const SizedBox(width: 8),
            _qtyBtn(LucideIcons.plus, onInc),
          ]),
        ]),
      ),
    );
  }

  Widget _qtyBtn(IconData iconData, VoidCallback onTap) => GestureDetector(
    onTap: onTap,
    child: Container(
      width: 22, height: 22,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: AppColors.border),
        color: AppColors.cardHi,
      ),
      child: Center(child: Icon(iconData, size: 14, color: AppColors.green)),
    ),
  );
}
