import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_theme.dart';
import '../../providers/cart_provider.dart';
import '../../providers/language_provider.dart';
import '../../widgets/primary_button.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

class OrderSuccessScreen extends StatelessWidget {
  const OrderSuccessScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final lang = context.watch<LanguageProvider>();
    return Scaffold(
      backgroundColor: AppColors.bg,
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(mainAxisSize: MainAxisSize.min, children: [
              // ── Glow + check ──────────────────────────────
              Stack(alignment: Alignment.center, children: [
                Container(
                  width: 180, height: 180,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: RadialGradient(
                        colors: [AppColors.greenAlpha(0.1), Colors.transparent]),
                  ),
                ),
                Container(
                  width: 72, height: 72,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppColors.greenAlpha(0.12),
                    border: Border.all(color: AppColors.greenAlpha(0.4), width: 2),
                    boxShadow: [
                      BoxShadow(color: AppColors.greenAlpha(0.2), blurRadius: 24),
                    ],
                  ),
                  child: Center(
                    child: Text('✓',
                        style: TextStyle(fontSize: 30, color: AppColors.green)),
                  ),
                ),
              ]),
              const SizedBox(height: 16),

              Text(lang.t('order_placed'), style: AppTheme.headingMD),
              const SizedBox(height: 6),
              Text(lang.t('your_order_confirmed'), style: AppTheme.bodySM),
              const SizedBox(height: 4),
              Text(lang.t('order_confirmed_sub'),
                  style: AppTheme.bodyXS.copyWith(color: AppColors.greyDim)),
              const SizedBox(height: 20),

              // ── Order details card ────────────────────────
              Container(
                width: double.infinity, padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: AppColors.card,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: AppColors.border),
                ),
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(lang.t('order_details_label'), style: AppTheme.label),
                  const SizedBox(height: 8),
                  _row(lang.t('order_id_label'), '#BO-2026-0483', AppColors.teal),
                  const SizedBox(height: 6),
                  _row(lang.t('total_amount_label'), '₹201', AppColors.green),
                  const SizedBox(height: 6),
                  _row(lang.t('est_delivery_label'),
                      lang.t('est_delivery_value'), AppColors.white),
                ]),
              ),
              const SizedBox(height: 12),

              PrimaryButton(
                icon: LucideIcons.package,
                label: lang.t('track_order'),
                fontSize: 12,
                onTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                    content: Text(lang.t('tracking_coming_soon'),
                        style: TextStyle(color: AppColors.snackText)),
                    backgroundColor: AppColors.snackBg,
                    behavior: SnackBarBehavior.floating,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10)),
                  ));
                },
              ),
              const SizedBox(height: 8),
              PrimaryButton(
                label: lang.t('back_to_home'),
                isOutline: true,
                fontSize: 12,
                onTap: () => Navigator.pushNamedAndRemoveUntil(
                    context, '/customer_home', (_) => false),
              ),
            ]),
          ),
        ),
      ),
    );
  }

  Widget _row(String label, String value, Color valColor) =>
      Row(children: [
        Expanded(child: Text(label, style: AppTheme.bodySM)),
        Text(value,
            style: AppTheme.bodySM
                .copyWith(color: valColor, fontWeight: FontWeight.w600)),
      ]);
}
