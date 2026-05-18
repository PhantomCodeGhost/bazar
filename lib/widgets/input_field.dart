import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

class InputField extends StatefulWidget {
  final IconData iconData;
  final String text;
  final bool isActive;
  final Widget? trailing;
  final bool isPassword;
  final TextEditingController? controller;
  final TextInputType? keyboardType;

  const InputField({
    super.key,
    required this.iconData,
    required this.text,
    this.isActive = false,
    this.trailing,
    this.isPassword = false,
    this.controller,
    this.keyboardType,
  });

  @override
  State<InputField> createState() => _InputFieldState();
}

class _InputFieldState extends State<InputField> {
  bool _obscureText = true;

  @override
  void initState() {
    super.initState();
    _obscureText = widget.isPassword;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14),
      decoration: BoxDecoration(
        color: AppColors.cardHi,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: widget.isActive ? AppColors.green : AppColors.border,
        ),
      ),
      child: Row(
        children: [
          Icon(widget.iconData, size: 16, color: AppColors.grey),
          const SizedBox(width: 10),
          Expanded(
            child: TextField(
              controller: widget.controller,
              obscureText: widget.isPassword ? _obscureText : false,
              keyboardType: widget.keyboardType,
              style: AppTheme.bodyMD.copyWith(color: AppColors.white),
              decoration: InputDecoration(
                hintText: widget.text,
                hintStyle: AppTheme.bodyMD.copyWith(color: AppColors.grey),
                border: InputBorder.none,
                contentPadding: const EdgeInsets.symmetric(vertical: 13),
              ),
            ),
          ),
          if (widget.isPassword)
            GestureDetector(
              onTap: () {
                setState(() {
                  _obscureText = !_obscureText;
                });
              },
              child: Icon(
                _obscureText ? LucideIcons.eye : LucideIcons.eyeOff,
                size: 16,
                color: AppColors.green,
              ),
            )
          else if (widget.trailing != null)
            widget.trailing!,
        ],
      ),
    );
  }
}
