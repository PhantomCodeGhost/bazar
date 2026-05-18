import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_theme.dart';
import '../../providers/saved_products_provider.dart';
import '../../providers/cart_provider.dart';
import '../../widgets/product_card.dart';
import '../../utils/snackbar_util.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

class SavedProductsScreen extends StatelessWidget {
  const SavedProductsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      body: SafeArea(
        child: Column(
          children: [
            // App bar
            Padding(
              padding: const EdgeInsets.fromLTRB(14, 8, 14, 6),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Icon(LucideIcons.chevronLeft,
                      color: AppColors.grey, size: 28),
                  ),
                  const SizedBox(width: 6),
                  Text('Saved Products',
                    style: AppTheme.bodyLG.copyWith(fontWeight: FontWeight.w600)),
                  const Spacer(),
                  Consumer<SavedProductsProvider>(
                    builder: (_, saved, __) => saved.count > 0
                        ? Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10, vertical: 4),
                            decoration: BoxDecoration(
                              color: AppColors.greenAlpha(0.1),
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(color: AppColors.greenAlpha(0.3)),
                            ),
                            child: Text('${saved.count} saved',
                              style: AppTheme.tiny.copyWith(
                                color: AppColors.green, fontWeight: FontWeight.w600)),
                          )
                        : const SizedBox.shrink(),
                  ),
                ],
              ),
            ),

            Expanded(
              child: Consumer<SavedProductsProvider>(
                builder: (context, saved, _) {
                  if (saved.savedProducts.isEmpty) {
                    return Center(
                      child: Padding(
                        padding: const EdgeInsets.all(32),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Container(
                              width: 72, height: 72,
                              decoration: BoxDecoration(
                                color: AppColors.red.withAlpha(18),
                                shape: BoxShape.circle,
                              ),
                              child: const Center(
                                child: Icon(Icons.favorite_border,
                                  size: 32, color: AppColors.red),
                              ),
                            ),
                            const SizedBox(height: 20),
                            Text('Nothing saved yet', style: AppTheme.headingXS),
                            const SizedBox(height: 8),
                            Text(
                              'Tap the ♡ on any product to save it here for quick access.',
                              textAlign: TextAlign.center,
                              style: AppTheme.bodySM.copyWith(
                                color: AppColors.greyDim, height: 1.6),
                            ),
                          ],
                        ),
                      ),
                    );
                  }

                  return ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
                    itemCount: saved.savedProducts.length,
                    itemBuilder: (context, i) {
                      final product = saved.savedProducts[i];
                      return Dismissible(
                        key: Key('saved-${product.id}'),
                        direction: DismissDirection.endToStart,
                        background: Container(
                          margin: const EdgeInsets.only(bottom: 8),
                          padding: const EdgeInsets.only(right: 20),
                          decoration: BoxDecoration(
                            color: AppColors.red.withAlpha(30),
                            borderRadius: BorderRadius.circular(14),
                          ),
                          alignment: Alignment.centerRight,
                          child: const Icon(Icons.favorite_border,
                            color: AppColors.red, size: 20),
                        ),
                        onDismissed: (_) {
                          saved.remove(product.id);
                          CustomSnackBar.show(context, '${product.name} unsaved');
                        },
                        child: ProductCard(
                          product: product,
                          onTap: () => Navigator.pushNamed(context, '/product_detail', arguments: product),
                          onAddCart: () {
                            context.read<CartProvider>().addProduct(product);
                            CustomSnackBar.show(context,
                              '${product.name} added to cart');
                          },
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
