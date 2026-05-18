import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_theme.dart';
import '../../providers/cart_provider.dart';
import '../../providers/language_provider.dart';
import '../../providers/auth_provider.dart';
import '../../widgets/primary_button.dart';
import '../../models/cart_item.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

class CheckoutScreen extends StatefulWidget {
  const CheckoutScreen({super.key});

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  int _deliveryIndex = 0;
  int _paymentIndex = 0;

  @override
  Widget build(BuildContext context) {
    final cart = context.watch<CartProvider>();
    final lang = context.watch<LanguageProvider>();
    final auth = context.watch<AuthProvider>();

    // Group items by store
    final Map<String, List<CartItem>> groupedItems = {};
    for (var item in cart.items) {
      groupedItems.putIfAbsent(item.product.storeName, () => []).add(item);
    }

    final stores = groupedItems.keys.toList();

    return Scaffold(
      backgroundColor: AppColors.bg,
      body: SafeArea(
        child: Column(children: [
          // Header
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
            child: Row(children: [
              GestureDetector(
                onTap: () => Navigator.pop(context),
                child: Icon(LucideIcons.chevronLeft, color: AppColors.grey, size: 24),
              ),
              const SizedBox(width: 8),
              Text(lang.t('checkout'), style: AppTheme.bodyLG.copyWith(fontWeight: FontWeight.w600)),
            ]),
          ),

          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 8),
                  
                  // Delivery Address
                  Text(lang.t('delivery_address'), style: AppTheme.label),
                  const SizedBox(height: 8),
                  _card([
                    Row(children: [
                      const Icon(LucideIcons.mapPin, size: 16, color: AppColors.green),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                          Text(auth.fullName, style: AppTheme.bodyMD.copyWith(fontWeight: FontWeight.w600)),
                          Text('42 Kothrud Society, Pune – 411038', style: AppTheme.bodyXS),
                        ]),
                      ),
                    ]),
                    const SizedBox(height: 8),
                    GestureDetector(
                      onTap: () => Navigator.pushNamed(context, '/addresses'),
                      child: Text(lang.t('change_address'), style: AppTheme.bodyXS.copyWith(color: AppColors.green)),
                    ),
                  ]),

                  const SizedBox(height: 12),
                  
                  // Order Summary (Grouped by Store)
                  Text('ORDER SUMMARY', style: AppTheme.label),
                  const SizedBox(height: 8),
                  ...stores.map((storeName) {
                    final items = groupedItems[storeName]!;
                    final storeTotal = items.fold<double>(0, (sum, e) => sum + e.total);
                    return _card([
                      Row(children: [
                        const Icon(LucideIcons.store, size: 14, color: AppColors.green),
                        const SizedBox(width: 8),
                        Text(storeName, style: AppTheme.bodySM.copyWith(fontWeight: FontWeight.bold, color: AppColors.white)),
                        const Spacer(),
                        Text('₹${storeTotal.toInt()}', style: AppTheme.bodySM.copyWith(fontWeight: FontWeight.bold, color: AppColors.green)),
                      ]),
                      const Divider(height: 20, thickness: 0.5),
                      ...items.map((item) => Padding(
                        padding: const EdgeInsets.only(bottom: 4),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text('${item.product.emoji} ${item.product.name} × ${item.quantity}', style: AppTheme.bodyXS),
                            Text('₹${item.total.toInt()}', style: AppTheme.bodyXS.copyWith(color: AppColors.grey)),
                          ],
                        ),
                      )),
                      const SizedBox(height: 8),
                      Text(
                        'This part of your order will be delivered by $storeName.',
                        style: AppTheme.tiny.copyWith(fontStyle: FontStyle.italic, color: AppColors.greyDim),
                      ),
                    ]);
                  }),

                  const SizedBox(height: 12),
                  Text(lang.t('delivery_method'), style: AppTheme.label),
                  const SizedBox(height: 8),
                  GestureDetector(
                    onTap: () => setState(() => _deliveryIndex = 0),
                    child: _deliveryOpt(LucideIcons.truck, lang.t('online_delivery_opt'), 'Consolidated delivery where possible', _deliveryIndex == 0, 'Free'),
                  ),
                  GestureDetector(
                    onTap: () => setState(() => _deliveryIndex = 1),
                    child: _deliveryOpt(LucideIcons.store, lang.t('in_store_pickup'), 'Visit each store and collect', _deliveryIndex == 1, null),
                  ),

                  const SizedBox(height: 12),
                  Text(lang.t('payment_method'), style: AppTheme.label),
                  const SizedBox(height: 8),
                  _card([
                    Row(children: [
                      _payOpt(LucideIcons.smartphone, 'UPI', _paymentIndex == 0, () => setState(() => _paymentIndex = 0)), 
                      const SizedBox(width: 8),
                      _payOpt(LucideIcons.creditCard, 'Card', _paymentIndex == 1, () => setState(() => _paymentIndex = 1)), 
                      const SizedBox(width: 8),
                      _payOpt(LucideIcons.banknote, 'COD', _paymentIndex == 2, () => setState(() => _paymentIndex = 2)),
                    ]),
                    const SizedBox(height: 8),
                    if (_paymentIndex == 0)
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(color: AppColors.greenAlpha(0.05), borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: AppColors.greenAlpha(0.4))),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Combined Payment to Bazar Online:', style: AppTheme.tiny.copyWith(color: AppColors.grey)),
                            const SizedBox(height: 6),
                            Row(children: [
                              const Icon(LucideIcons.shieldCheck, size: 14, color: AppColors.green),
                              const SizedBox(width: 8),
                              Text('bazar.online@upi', style: AppTheme.bodyMD.copyWith(color: AppColors.green, fontWeight: FontWeight.w600)),
                            ]),
                            const SizedBox(height: 4),
                            Text('Your payment will be split and sent to all ${stores.length} shops automatically.', 
                                style: AppTheme.tiny.copyWith(fontSize: 9, color: AppColors.greyDim)),
                          ],
                        ),
                      ),
                  ]),
                  
                  const SizedBox(height: 24),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(lang.t('total'), style: AppTheme.headingSM),
                      Text('₹${cart.total.toInt()}', style: AppTheme.headingSM.copyWith(color: AppColors.green)),
                    ],
                  ),
                  const SizedBox(height: 16),
                  PrimaryButton(
                    icon: LucideIcons.circleCheck, 
                    label: lang.t('place_order'), 
                    fontSize: 14,
                    onTap: () {
                      final total = cart.total.toInt();
                      cart.clear();
                      Navigator.pushReplacementNamed(context, '/order_success', arguments: total);
                    }
                  ),
                  const SizedBox(height: 32),
                ],
              ),
            ),
          ),
        ]),
      ),
    );
  }

  Widget _card(List<Widget> children) => Container(
    width: double.infinity, padding: const EdgeInsets.all(14), margin: const EdgeInsets.only(bottom: 8),
    decoration: BoxDecoration(color: AppColors.card, borderRadius: BorderRadius.circular(16), border: Border.all(color: AppColors.border)),
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: children),
  );

  Widget _deliveryOpt(IconData iconData, String title, String sub, bool selected, String? badge) => Container(
    margin: const EdgeInsets.only(bottom: 8),
    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
    decoration: BoxDecoration(color: selected ? AppColors.greenAlpha(0.04) : AppColors.card,
      borderRadius: BorderRadius.circular(14), border: Border.all(color: selected ? AppColors.greenAlpha(0.5) : AppColors.border)),
    child: Row(children: [
      Icon(iconData, size: 16, color: selected ? AppColors.white : AppColors.grey),
      const SizedBox(width: 12),
      Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(title, style: AppTheme.bodyMD.copyWith(fontWeight: FontWeight.w600, color: selected ? AppColors.white : AppColors.grey)),
        Text(sub, style: AppTheme.bodyXS.copyWith(color: selected ? AppColors.grey : AppColors.greyDim)),
      ])),
      if (selected) Icon(LucideIcons.circleCheck, size: 16, color: AppColors.green),
    ]),
  );

  Widget _payOpt(IconData iconData, String label, bool active, VoidCallback onTap) => Expanded(
    child: GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 8),
        decoration: BoxDecoration(borderRadius: BorderRadius.circular(10),
          color: active ? AppColors.greenAlpha(0.08) : null,
          border: Border.all(color: active ? AppColors.greenAlpha(0.4) : AppColors.border)),
        child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
          Icon(iconData, size: 14, color: active ? AppColors.green : AppColors.grey),
          const SizedBox(width: 6),
          Text(label, style: AppTheme.bodyXS.copyWith(color: active ? AppColors.green : AppColors.grey, fontWeight: active ? FontWeight.w600 : FontWeight.w400)),
        ]),
      ),
    ),
  );
}
