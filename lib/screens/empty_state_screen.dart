import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import '../widgets/bottom_nav_bar.dart';
import '../widgets/primary_button.dart';

class EmptyStateScreen extends StatelessWidget {
  const EmptyStateScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      body: SafeArea(child: Column(children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
          child: Row(children: [
            GestureDetector(onTap: () => Navigator.pop(context),
              child: Text('‹', style: AppTheme.headingSM.copyWith(color: AppColors.grey, fontSize: 22))),
            const SizedBox(width: 6),
            Expanded(child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
              decoration: BoxDecoration(color: AppColors.cardHi, borderRadius: BorderRadius.circular(12),
                border: Border.all(color: AppColors.border)),
              child: Row(children: [
                const Text('🔍', style: TextStyle(fontSize: 12)),
                const SizedBox(width: 8),
                Text('dragon fruit', style: AppTheme.bodyMD.copyWith(color: AppColors.grey)),
              ]),
            )),
          ]),
        ),
        Expanded(child: Center(
          child: Padding(padding: const EdgeInsets.all(24),
            child: Column(mainAxisSize: MainAxisSize.min, children: [
              Text('🔍', style: TextStyle(fontSize: 48, color: AppColors.greyDim)),
              const SizedBox(height: 16),
              Text('No Products Found', style: AppTheme.headingXS),
              const SizedBox(height: 6),
              Text('No results for "dragon fruit"', style: AppTheme.bodySM),
              const SizedBox(height: 4),
              Text('कोई उत्पाद नहीं मिला', style: AppTheme.bodyXS.copyWith(color: AppColors.greyDim)),
              const SizedBox(height: 20),
              Text('Try a different search term or remove some filters to see more results',
                textAlign: TextAlign.center, style: AppTheme.bodyXS.copyWith(height: 1.7)),
              const SizedBox(height: 20),
              SizedBox(width: 160, child: PrimaryButton(label: '✕ Clear Filters', fontSize: 12, onTap: () => Navigator.pop(context))),
              const SizedBox(height: 8),
              SizedBox(width: 160, child: PrimaryButton(label: '🏠 Browse All', isOutline: true, fontSize: 12,
                onTap: () => Navigator.pushReplacementNamed(context, '/customer_home'))),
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
