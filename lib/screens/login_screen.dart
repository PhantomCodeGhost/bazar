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
              const SizedBox(height: 48),
              // Logo
              Center(
                child: Container(
                  width: 56, height: 56,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppColors.card,
                    border: Border.all(color: AppColors.greenAlpha(0.3)),
                  ),
                    child: Icon(LucideIcons.shoppingCart, size: 24, color: AppColors.green),
                ),
              ),
              const SizedBox(height: 20),
              Text(lang.t('welcome_back'), style: AppTheme.headingLG),
              const SizedBox(height: 4),
              Text(lang.t('sign_in_to_account'),
                  style: AppTheme.bodySM),
              const SizedBox(height: 24),

              // Mobile / Email field
              Text(lang.t('mobile_or_email'), style: AppTheme.label),
              const SizedBox(height: 8),
              const InputField(iconData: LucideIcons.smartphone, text: '+91 98765 43210'),
              const SizedBox(height: 10),

              // Password field
              Text(lang.t('password'), style: AppTheme.label),
              const SizedBox(height: 8),
              const InputField(
                iconData: LucideIcons.lock,
                text: '••••••••',
                isActive: true,
                isPassword: true,
                trailing: Icon(LucideIcons.eye, size: 16, color: AppColors.green),
              ),
              const SizedBox(height: 8),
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
                      style: AppTheme.bodyXS.copyWith(color: AppColors.green)),
                ),
              ),
              const SizedBox(height: 16),

              PrimaryButton(
                icon: LucideIcons.key,
                label: lang.t('login'),
                fontSize: 12,
                onTap: () {
                  context.read<AuthProvider>().login();
                  final role = context.read<AuthProvider>().role;
                  Navigator.pushReplacementNamed(
                    context,
                    role == UserRole.customer ? '/customer_home' : '/retailer_home',
                  );
                },
              ),
              const SizedBox(height: 10),
              PrimaryButton(
                icon: LucideIcons.smartphone,
                label: lang.t('login_with_otp'),
                isOutline: true,
                fontSize: 12,
                onTap: () {
                  context.read<AuthProvider>().login();
                  final role = context.read<AuthProvider>().role;
                  Navigator.pushReplacementNamed(
                    context,
                    role == UserRole.customer ? '/customer_home' : '/retailer_home',
                  );
                },
              ),
              const SizedBox(height: 16),
              Center(
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(lang.t('new_here'), style: AppTheme.bodyXS),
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
                          style: AppTheme.bodyXS
                              .copyWith(color: AppColors.green)),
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
