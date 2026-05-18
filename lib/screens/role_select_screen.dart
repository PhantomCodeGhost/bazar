import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import '../providers/auth_provider.dart';
import '../providers/language_provider.dart';
import '../widgets/primary_button.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

class RoleSelectScreen extends StatelessWidget {
  const RoleSelectScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final lang = context.watch<LanguageProvider>();
    return Scaffold(
      backgroundColor: AppColors.bg,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Consumer<AuthProvider>(
            builder: (_, auth, __) => Column(
              children: [
                const SizedBox(height: 40),
                Text(
                  'STEP 2 OF 2',
                  style: AppTheme.label.copyWith(
                    color: AppColors.green, letterSpacing: 2.5, fontSize: 9,
                  ),
                ),
                const SizedBox(height: 10),
                Text(lang.t('i_am_a'), style: AppTheme.headingMD),
                const SizedBox(height: 4),
                Text(
                  lang.t('choose_role'),
                  style: AppTheme.bodySM,
                ),
                const SizedBox(height: 28),
                // Customer card
                _RoleCard(
                  iconData: LucideIcons.shoppingCart,
                  title: lang.t('customer'),
                  desc: lang.t('customer_desc'),
                  selected: auth.role == UserRole.customer,
                  onTap: () => auth.setRole(UserRole.customer),
                ),
                const SizedBox(height: 12),
                // Retailer card
                _RoleCard(
                  iconData: LucideIcons.leaf,
                  title: lang.t('retailer'),
                  desc: lang.t('retailer_desc'),
                  selected: auth.role == UserRole.retailer,
                  onTap: () => auth.setRole(UserRole.retailer),
                ),
                const SizedBox(height: 20),
                PrimaryButton(
                  label: lang.t('get_started'),
                  fontSize: 12,
                  onTap: () => Navigator.pushReplacementNamed(context, '/register'),
                ),
                const SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(lang.t('already_have_account'),
                        style: AppTheme.bodyXS),
                    GestureDetector(
                      onTap: () =>
                          Navigator.pushReplacementNamed(context, '/login'),
                      child: Text(lang.t('login'),
                          style: AppTheme.bodyXS
                              .copyWith(color: AppColors.green)),
                    ),
                  ],
                ),
                const Spacer(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _RoleCard extends StatelessWidget {
  final IconData iconData;
  final String title;
  final String desc;
  final bool selected;
  final VoidCallback onTap;

  const _RoleCard({
    required this.iconData,
    required this.title,
    required this.desc,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
        decoration: BoxDecoration(
          color: selected ? AppColors.greenAlpha(0.04) : AppColors.card,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(
            color: selected ? AppColors.greenAlpha(0.6) : AppColors.border,
            width: 1.5,
          ),
        ),
        child: Row(
          children: [
            Icon(iconData, size: 30, color: selected ? AppColors.green : AppColors.grey),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title,
                      style: AppTheme.bodyLG
                          .copyWith(fontWeight: FontWeight.w600)),
                  const SizedBox(height: 3),
                  Text(desc,
                      style: AppTheme.bodyXS.copyWith(height: 1.5)),
                ],
              ),
            ),
            const SizedBox(width: 8),
            if (selected)
              Text('✓',
                  style: TextStyle(fontSize: 16, color: AppColors.green))
            else
              Text('○',
                  style: TextStyle(fontSize: 16, color: AppColors.greyDim)),
          ],
        ),
      ),
    );
  }
}
