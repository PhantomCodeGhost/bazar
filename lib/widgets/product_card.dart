import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import '../models/product.dart';
import 'badge_widget.dart';

Color _hexToColor(String hex) {
  hex = hex.replaceFirst('#', '');
  return Color(int.parse('FF$hex', radix: 16));
}

class ProductCard extends StatelessWidget {
  final Product product;
  final VoidCallback? onTap;
  final VoidCallback? onAddCart;
  final bool showRating;

  const ProductCard({
    super.key,
    required this.product,
    this.onTap,
    this.onAddCart,
    this.showRating = false,
  });

  String get _etaLabel {
    if (product.distance <= 1.0) return '~15 min';
    if (product.distance <= 2.0) return '~25 min';
    if (product.distance <= 3.0) return '~35 min';
    return '~45 min';
  }

  String get _deliveryTag {
    if (product.distance <= 1.0) return 'Fast Delivery';
    if (product.distance <= 2.0) return 'Nearby';
    return '';
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 8),
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: AppColors.card,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: AppColors.border),
        ),
        child: Row(
          children: [
            // Product thumbnail
            Container(
              width: 56, height: 56,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                gradient: LinearGradient(
                  begin: Alignment.topLeft, end: Alignment.bottomRight,
                  colors: [
                    _hexToColor(product.gradientStart),
                    _hexToColor(product.gradientEnd),
                  ],
                ),
              ),
              child: Center(
                child: Text(product.emoji, style: const TextStyle(fontSize: 24)),
              ),
            ),
            const SizedBox(width: 12),
            // Product info
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    product.name,
                    style: AppTheme.bodyMD.copyWith(fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 3),
                  Row(
                    children: [
                      Text(
                        '₹${product.price.toInt()}',
                        style: AppTheme.bodyLG.copyWith(
                          color: AppColors.green, fontWeight: FontWeight.w700,
                        ),
                      ),
                      Text(
                        ' /${product.unit}',
                        style: AppTheme.tiny.copyWith(fontSize: 9),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  // Hyperlocal delivery info
                  Wrap(
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      Text(
                        '📍 ${product.distance} km · $_etaLabel',
                        style: AppTheme.tiny.copyWith(fontSize: 10, color: AppColors.grey),
                      ),
                      if (_deliveryTag.isNotEmpty) ...[
                        const SizedBox(width: 6),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 1),
                          decoration: BoxDecoration(
                            color: AppColors.greenAlpha(0.1),
                            borderRadius: BorderRadius.circular(6),
                            border: Border.all(color: AppColors.greenAlpha(0.3)),
                          ),
                          child: Text(
                            _deliveryTag,
                            style: AppTheme.tiny.copyWith(
                              fontSize: 8, color: AppColors.green,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                  if (showRating) ...[
                    const SizedBox(height: 2),
                    Text(
                      '${product.storeName} · ⭐ ${product.rating}',
                      style: AppTheme.tiny.copyWith(fontSize: 9, color: AppColors.greyDim),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ],
              ),
            ),
            const SizedBox(width: 8),
            // Right side: badge + cart button
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                BadgeWidget(status: product.stockStatus),
                if (onAddCart != null) ...[
                  const SizedBox(height: 6),
                  GestureDetector(
                    onTap: onAddCart,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: AppColors.green,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        '+ Cart',
                        style: AppTheme.tiny.copyWith(
                          color: Colors.black, fontWeight: FontWeight.w600, fontSize: 9,
                        ),
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ],
        ),
      ),
    );
  }
}
