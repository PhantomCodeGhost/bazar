import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_theme.dart';
import '../../providers/cart_provider.dart';
import '../../providers/language_provider.dart';
import '../../providers/auth_provider.dart';
import '../../widgets/primary_button.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

class CheckoutScreen extends StatefulWidget {
  const CheckoutScreen({super.key});

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  int _deliveryIndex = 0;
  int _paymentIndex = 0;
  String? _selectedStore;

  @override
  Widget build(BuildContext context) {
    final cart = context.watch<CartProvider>();
    final lang = context.watch<LanguageProvider>();
    final auth = context.watch<AuthProvider>();

    final stores = cart.items.map((e) => e.product.storeName).toSet().toList();
    if (_selectedStore == null && stores.isNotEmpty) {
      _selectedStore = stores.first;
    } else if (_selectedStore != null && !stores.contains(_selectedStore) && stores.isNotEmpty) {
      _selectedStore = stores.first;
    }

    final storeItems = cart.items.where((e) => e.product.storeName == _selectedStore).toList();
    final storeTotal = storeItems.fold<double>(0, (sum, e) => sum + (e.product.price * e.quantity));
    final storeItemCount = storeItems.fold<int>(0, (sum, e) => sum + e.quantity);
    return Scaffold(
      backgroundColor: AppColors.bg,
      body: SafeArea(
        child: Column(children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
            child: Row(children: [
              GestureDetector(onTap: () => Navigator.pop(context),
                child: Text('‹', style: AppTheme.headingSM.copyWith(color: AppColors.grey, fontSize: 22))),
              const SizedBox(width: 6),
              Text(lang.t('checkout'), style: AppTheme.bodyLG.copyWith(fontWeight: FontWeight.w600)),
            ]),
          ),
          Expanded(child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 14),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              const SizedBox(height: 4),
              if (stores.length > 1) ...[
                Text('SELECT SHOP TO ORDER FROM', style: AppTheme.label),
                const SizedBox(height: 8),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: stores.map((s) => GestureDetector(
                      onTap: () => setState(() => _selectedStore = s),
                      child: Container(
                        margin: const EdgeInsets.only(right: 8),
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                        decoration: BoxDecoration(
                          color: _selectedStore == s ? AppColors.greenAlpha(0.15) : AppColors.card,
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(color: _selectedStore == s ? AppColors.green : AppColors.border),
                        ),
                        child: Text(s, style: AppTheme.bodySM.copyWith(color: _selectedStore == s ? AppColors.green : AppColors.white)),
                      ),
                    )).toList(),
                  ),
                ),
                const SizedBox(height: 16),
              ],
              Text('DELIVERY ADDRESS', style: AppTheme.label),
              const SizedBox(height: 8),
              _card([
                Row(children: [
                  const Icon(LucideIcons.mapPin, size: 16), const SizedBox(width: 10),
                  Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text('Priya Sharma', style: AppTheme.bodyMD.copyWith(fontWeight: FontWeight.w600)),
                    Text('42 Kothrud Society, Pune – 411038', style: AppTheme.bodyXS),
                  ]),
                ]),
                const SizedBox(height: 8),
                GestureDetector(
                  onTap: () => Navigator.pushNamed(context, '/addresses'),
                  child: Text('+ Change Address', style: AppTheme.bodyXS.copyWith(color: AppColors.green)),
                ),
              ]),
              const SizedBox(height: 12),
              Text('DELIVERY METHOD', style: AppTheme.label),
              const SizedBox(height: 8),
              GestureDetector(
                onTap: () => setState(() => _deliveryIndex = 0),
                child: _deliveryOpt(LucideIcons.truck, lang.t('online_delivery_opt'), 'Delivered in 2–4 hours · FREE', _deliveryIndex == 0, 'Free'),
              ),
              GestureDetector(
                onTap: () => setState(() => _deliveryIndex = 1),
                child: _deliveryOpt(LucideIcons.store, lang.t('in_store_pickup'), 'Visit the store and collect', _deliveryIndex == 1, null),
              ),
              const SizedBox(height: 4),
              Text('PAYMENT METHOD', style: AppTheme.label),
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
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
                    decoration: BoxDecoration(color: AppColors.greenAlpha(0.05), borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: AppColors.greenAlpha(0.4))),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Paying Retailer:', style: AppTheme.tiny.copyWith(color: AppColors.grey)),
                        const SizedBox(height: 6),
                        Row(children: [
                          Icon(LucideIcons.store, size: 14, color: AppColors.white),
                          const SizedBox(width: 8),
                          Expanded(child: Text(_selectedStore ?? '', style: AppTheme.bodySM.copyWith(color: AppColors.white, fontWeight: FontWeight.w600))),
                        ]),
                        const SizedBox(height: 6),
                        Row(children: [
                          Icon(LucideIcons.smartphone, size: 14, color: AppColors.green),
                          const SizedBox(width: 8),
                          Text(auth.getStoreUpi(_selectedStore ?? ''), style: AppTheme.bodyMD.copyWith(color: AppColors.green, fontWeight: FontWeight.w600)),
                        ]),
                      ],
                    ),
                  ),
                if (_paymentIndex == 1)
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
                    decoration: BoxDecoration(color: AppColors.cardHi, borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: AppColors.border)),
                    child: Row(children: [
                      const Icon(LucideIcons.creditCard, size: 14), const SizedBox(width: 8),
                      Text('**** **** **** 4242', style: AppTheme.bodySM.copyWith(color: AppColors.white)),
                    ]),
                  ),
              ]),
              const SizedBox(height: 12),
              _card([Row(children: [
                Expanded(child: Text('$storeItemCount items from $_selectedStore · ₹${storeTotal.toInt()}', style: AppTheme.bodySM)),
                Text('View Items', style: AppTheme.bodySM.copyWith(color: AppColors.green)),
              ])]),
              const SizedBox(height: 12),
              PrimaryButton(icon: LucideIcons.shoppingCart, label: 'Place Order · ₹${storeTotal.toInt()}', fontSize: 12,
                onTap: () {
                  final total = storeTotal.toInt();
                  if (_selectedStore != null) {
                    cart.clearStore(_selectedStore!);
                  }
                  Navigator.pushReplacementNamed(context, '/order_success', arguments: total);
                }),
              const SizedBox(height: 20),
            ]),
          )),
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
      Container(width: 16, height: 16,
        decoration: BoxDecoration(shape: BoxShape.circle, border: Border.all(color: selected ? AppColors.green : AppColors.greyDim, width: 1.5),
          gradient: selected ? RadialGradient(colors: [AppColors.green, AppColors.green, Colors.transparent, Colors.transparent], stops: const [0, 0.4, 0.4, 1]) : null)),
      const SizedBox(width: 12),
      Icon(iconData, size: 16, color: selected ? AppColors.white : AppColors.grey),
      const SizedBox(width: 10),
      Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(title, style: AppTheme.bodyMD.copyWith(fontWeight: FontWeight.w600, color: selected ? AppColors.white : AppColors.grey)),
        Text(sub, style: AppTheme.bodyXS.copyWith(color: selected ? AppColors.grey : AppColors.greyDim)),
      ])),
      if (badge != null) Container(padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 3),
        decoration: BoxDecoration(borderRadius: BorderRadius.circular(20), color: AppColors.greenAlpha(0.12), border: Border.all(color: AppColors.greenAlpha(0.4))),
        child: Text(badge, style: AppTheme.tiny.copyWith(color: AppColors.green, fontWeight: FontWeight.w600, fontSize: 10))),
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
