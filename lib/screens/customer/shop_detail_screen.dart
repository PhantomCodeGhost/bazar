import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_theme.dart';
import '../../models/shop.dart';
import '../../models/product.dart';
import '../../providers/cart_provider.dart';
import '../../widgets/product_card.dart';
import '../../utils/snackbar_util.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

class ShopDetailScreen extends StatelessWidget {
  final Shop shop;
  const ShopDetailScreen({super.key, required this.shop});

  @override
  Widget build(BuildContext context) {
    final cart = context.read<CartProvider>();
    final shopProducts = SampleProducts.nearby.where((p) => p.storeName == shop.name).toList();

    return Scaffold(
      backgroundColor: AppColors.bg,
      body: SafeArea(
        child: Column(
          children: [
            // Header
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Icon(LucideIcons.chevronLeft, color: AppColors.grey, size: 28),
                  ),
                  const SizedBox(width: 6),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(shop.name, style: AppTheme.bodyLG.copyWith(fontWeight: FontWeight.w600)),
                      Text(shop.address, style: AppTheme.tiny),
                    ],
                  ),
                  const Spacer(),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: AppColors.greenAlpha(0.1),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: AppColors.greenAlpha(0.3)),
                    ),
                    child: Row(children: [
                      const Icon(LucideIcons.star, size: 12, color: AppColors.green),
                      const SizedBox(width: 4),
                      Text('${shop.rating}', style: AppTheme.bodySM.copyWith(color: AppColors.green, fontWeight: FontWeight.w600)),
                    ]),
                  ),
                ],
              ),
            ),

            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 12),
                    Text('AVAILABLE PRODUCTS', style: AppTheme.label),
                    const SizedBox(height: 12),
                    if (shopProducts.isEmpty)
                      Center(
                        child: Padding(
                          padding: const EdgeInsets.all(40.0),
                          child: Text('No products found for this shop', style: AppTheme.bodyMD),
                        ),
                      )
                    else
                      ...shopProducts.map((p) => ProductCard(
                            product: p,
                            onTap: () => Navigator.pushNamed(context, '/product_detail', arguments: p),
                            onAddCart: () {
                              cart.addProduct(p);
                              CustomSnackBar.show(context, '${p.name} added to cart');
                            },
                          )),
                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
