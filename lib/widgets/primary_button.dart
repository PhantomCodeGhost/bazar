import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';

class PrimaryButton extends StatelessWidget {
  final String label;
  final VoidCallback? onTap;
  final bool isOutline;
  final bool isRed;
  final double fontSize;
  final IconData? icon;

  const PrimaryButton({
    super.key,
    required this.label,
    this.onTap,
    this.isOutline = false,
    this.isRed = false,
    this.fontSize = 14,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    final Color bg = isRed
        ? AppColors.red
        : (isOutline ? Colors.transparent : AppColors.green);
    final Color fg = isRed
        ? AppColors.white
        : (isOutline ? AppColors.green : Colors.black);
    final border = isOutline
        ? Border.all(color: AppColors.green, width: 1.5)
        : null;
    final shadow = isOutline
        ? null
        : [
            BoxShadow(
              color: (isRed ? AppColors.red : AppColors.green).withAlpha(64),
              blurRadius: 20, offset: const Offset(0, 4),
            ),
          ];

    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 16),
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(14),
          border: border,
          boxShadow: shadow,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (icon != null) ...[
              Icon(icon, size: fontSize + 4, color: fg),
              const SizedBox(width: 8),
            ],
            Text(
              label,
              textAlign: TextAlign.center,
              style: AppTheme.bodyMD.copyWith(
                color: fg, fontWeight: FontWeight.w500,
                fontSize: fontSize, letterSpacing: 0.5,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
