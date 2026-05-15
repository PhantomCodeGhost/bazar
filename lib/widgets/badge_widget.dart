import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import '../models/product.dart';
import '../providers/language_provider.dart';

class BadgeWidget extends StatelessWidget {
  final StockStatus status;
  final String? customLabel;

  const BadgeWidget({super.key, required this.status, this.customLabel});

  @override
  Widget build(BuildContext context) {
    final lang = context.watch<LanguageProvider>();

    Color color;
    String label;
    switch (status) {
      case StockStatus.inStock:
        color = AppColors.green;
        label = customLabel ?? lang.t('in_stock');
      case StockStatus.lowStock:
        color = AppColors.amber;
        label = customLabel ?? lang.t('low_stock');
      case StockStatus.outOfStock:
        color = AppColors.red;
        label = customLabel ?? lang.t('out_of_stock');
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: color.withAlpha(26),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color.withAlpha(90)),
      ),
      child: Text(
        label,
        style: AppTheme.tiny.copyWith(
          color: color, fontWeight: FontWeight.w600,
          fontSize: 9, letterSpacing: 0.3,
        ),
      ),
    );
  }
}

class StatusBadge extends StatelessWidget {
  final String label;
  final Color color;

  const StatusBadge({super.key, required this.label, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: color.withAlpha(26),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color.withAlpha(90)),
      ),
      child: Text(
        label,
        style: AppTheme.tiny.copyWith(
          color: color, fontWeight: FontWeight.w600, fontSize: 9,
        ),
      ),
    );
  }
}
