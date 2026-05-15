import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import '../widgets/bottom_nav_bar.dart';
import '../widgets/primary_button.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

class ErrorStateScreen extends StatelessWidget {
  const ErrorStateScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      body: SafeArea(child: Column(children: [
        Opacity(opacity: 0.4, child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
          child: Row(children: [
            GestureDetector(onTap: () => Navigator.pop(context),
              child: Icon(LucideIcons.chevronLeft, color: AppColors.grey, size: 28)),
            const SizedBox(width: 6),
            Text('Browse', style: AppTheme.bodyLG.copyWith(fontWeight: FontWeight.w600)),
          ]),
        )),
        Expanded(child: Center(
          child: Padding(padding: const EdgeInsets.all(24),
            child: Column(mainAxisSize: MainAxisSize.min, children: [
              // Error banner
              Container(width: double.infinity, padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(borderRadius: BorderRadius.circular(14),
                  color: AppColors.redAlpha(0.08), border: Border.all(color: AppColors.redAlpha(0.3))),
                child: Row(children: [
                  const Icon(LucideIcons.info, size: 18, color: AppColors.red),
                  const SizedBox(width: 10),
                  Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text('Connection Error', style: AppTheme.bodyMD.copyWith(color: AppColors.red, fontWeight: FontWeight.w600)),
                    Text('Could not connect to the server', style: AppTheme.bodyXS),
                  ])),
                ]),
              ),
              const SizedBox(height: 20),
              Icon(LucideIcons.wifiOff, size: 44, color: AppColors.greyDim),
              const SizedBox(height: 16),
              Text('No Connection', style: AppTheme.headingXS),
              const SizedBox(height: 6),
              Text('Check your internet and try again', style: AppTheme.bodySM),
              const SizedBox(height: 4),
              Text('इंटरनेट कनेक्शन जांचें', style: AppTheme.bodyXS.copyWith(color: AppColors.greyDim)),
              const SizedBox(height: 24),
              SizedBox(width: 160, child: PrimaryButton(icon: LucideIcons.refreshCw, label: 'Retry', fontSize: 12, onTap: () => Navigator.pop(context))),
              const SizedBox(height: 12),
              Text('Showing cached data below', style: AppTheme.bodyXS.copyWith(color: AppColors.greyDim)),
            ]),
          ),
        )),
        BottomNavBar(currentIndex: 1, onTap: (i) {
          if (i == 0) Navigator.pushReplacementNamed(context, '/customer_home');
          if (i == 2) Navigator.pushNamed(context, '/cart');
          if (i == 3) Navigator.pushNamed(context, '/notifications');
          if (i == 4) Navigator.pushNamed(context, '/profile');
        }),
      ])),
    );
  }
}
