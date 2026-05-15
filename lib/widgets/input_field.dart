import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';

class InputField extends StatelessWidget {
  final IconData iconData;
  final String text;
  final bool isActive;
  final Widget? trailing;
  final bool isPassword;

  const InputField({
    super.key,
    required this.iconData,
    required this.text,
    this.isActive = false,
    this.trailing,
    this.isPassword = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
      decoration: BoxDecoration(
        color: AppColors.cardHi,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isActive ? AppColors.green : AppColors.border,
        ),
      ),
      child: Row(
        children: [
          Icon(iconData, size: 16, color: AppColors.grey),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              text,
              style: AppTheme.bodyMD.copyWith(
                color: isActive || isPassword ? AppColors.white : AppColors.grey,
              ),
            ),
          ),
          if (trailing != null) trailing!,
        ],
      ),
    );
  }
}
