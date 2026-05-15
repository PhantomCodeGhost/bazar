import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';

class ToggleRow extends StatelessWidget {
  final IconData iconData;
  final String label;
  final String? subtitle;
  final bool isOn;
  final ValueChanged<bool>? onChanged;

  const ToggleRow({
    super.key,
    required this.iconData,
    required this.label,
    this.subtitle,
    this.isOn = true,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => onChanged?.call(!isOn),
      child: Container(
        margin: const EdgeInsets.only(bottom: 8),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
        decoration: BoxDecoration(
          color: AppColors.card,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppColors.border),
        ),
        child: Row(
          children: [
            Icon(iconData, size: 16, color: isOn ? AppColors.green : AppColors.grey),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(label, style: AppTheme.bodyMD.copyWith(fontWeight: FontWeight.w600)),
                  if (subtitle != null) ...[
                    const SizedBox(height: 2),
                    Text(subtitle!, style: AppTheme.bodyXS),
                  ],
                ],
              ),
            ),
            const SizedBox(width: 10),
            _Toggle(isOn: isOn),
          ],
        ),
      ),
    );
  }
}

class _Toggle extends StatelessWidget {
  final bool isOn;
  const _Toggle({required this.isOn});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 36, height: 20,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: isOn ? AppColors.greenAlpha(0.25) : AppColors.cardHi,
        border: Border.all(
          color: isOn ? AppColors.greenAlpha(0.5) : AppColors.border,
        ),
      ),
      child: AnimatedAlign(
        duration: const Duration(milliseconds: 200),
        alignment: isOn ? Alignment.centerRight : Alignment.centerLeft,
        child: Container(
          margin: const EdgeInsets.all(2),
          width: 14, height: 14,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: isOn ? AppColors.green : AppColors.greyDim,
            boxShadow: isOn
                ? [BoxShadow(color: AppColors.greenAlpha(0.5), blurRadius: 4)]
                : null,
          ),
        ),
      ),
    );
  }
}
