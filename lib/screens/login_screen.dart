import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import '../providers/auth_provider.dart';
import '../widgets/primary_button.dart';
import '../widgets/input_field.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import '../providers/language_provider.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final lang = context.watch<LanguageProvider>();
    return Scaffold(
      backgroundColor: AppColors.bg,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 64),
              // Logo
              Center(
                child: Container(
                  width: 64, height: 64,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppColors.card,
                    border: Border.all(color: AppColors.greenAlpha(0.3), width: 2),
                  ),
                    child: Icon(LucideIcons.shoppingCart, size: 28, color: AppColors.green),
                ),
              ),
              const SizedBox(height: 32),
              Text(lang.t('welcome_back'), style: AppTheme.headingXL),
              const SizedBox(height: 8),
              Text(lang.t('sign_in_to_account'),
                  style: AppTheme.bodyMD.copyWith(color: AppColors.grey)),
              const SizedBox(height: 32),

              // Mobile / Email field
              Text(lang.t('mobile_or_email'), style: AppTheme.label),
              const SizedBox(height: 10),
              const InputField(iconData: LucideIcons.smartphone, text: '+91 98765 43210', isActive: true),
              const SizedBox(height: 16),

              // Password field
              Text(lang.t('password'), style: AppTheme.label),
              const SizedBox(height: 10),
              const InputField(
                iconData: LucideIcons.lock,
                text: '••••••••',
                isActive: false,
                isPassword: true,
                trailing: Icon(LucideIcons.eye, size: 16, color: AppColors.green),
              ),
              const SizedBox(height: 12),
              Align(
                alignment: Alignment.centerRight,
                child: GestureDetector(
                  onTap: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(lang.t('coming_soon'), style: TextStyle(color: AppColors.snackText)),
                        backgroundColor: AppColors.snackBg,
                        behavior: SnackBarBehavior.floating,
                      ),
                    );
                  },
                  child: Text(lang.t('forgot_password'),
                      style: AppTheme.bodySM.copyWith(color: AppColors.green, fontWeight: FontWeight.w600)),
                ),
              ),
              const SizedBox(height: 32),

              PrimaryButton(
                icon: LucideIcons.key,
                label: lang.t('login'),
                fontSize: 14,
                onTap: () {
                  context.read<AuthProvider>().login();
                  final role = context.read<AuthProvider>().role;
                  Navigator.pushReplacementNamed(
                    context,
                    role == UserRole.customer ? '/customer_home' : '/retailer_home',
                  );
                },
              ),
              const SizedBox(height: 12),
              PrimaryButton(
                icon: LucideIcons.smartphone,
                label: lang.t('login_with_otp'),
                isOutline: true,
                fontSize: 14,
                onTap: () {
                  context.read<AuthProvider>().login();
                  final role = context.read<AuthProvider>().role;
                  Navigator.pushReplacementNamed(
                    context,
                    role == UserRole.customer ? '/customer_home' : '/retailer_home',
                  );
                },
              ),
              const SizedBox(height: 24),
              Center(
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(lang.t('new_here'), style: AppTheme.bodySM),
                    const SizedBox(width: 4),
                    GestureDetector(
                      onTap: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(lang.t('sign_up_coming_soon'), style: TextStyle(color: AppColors.snackText)),
                            backgroundColor: AppColors.snackBg,
                            behavior: SnackBarBehavior.floating,
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                          ),
                        );
                      },
                      child: Text(lang.t('create_account'),
                          style: AppTheme.bodySM
                              .copyWith(color: AppColors.green, fontWeight: FontWeight.w600)),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
