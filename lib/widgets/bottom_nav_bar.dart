import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:provider/provider.dart';
import '../theme/app_colors.dart';
import '../providers/language_provider.dart';

class BottomNavBar extends StatelessWidget {
  final int currentIndex;
  final bool isRetailer;
  final ValueChanged<int> onTap;

  const BottomNavBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
    this.isRetailer = false,
  });

  @override
  Widget build(BuildContext context) {
    final lang = context.watch<LanguageProvider>();

    final items = isRetailer
        ? [
            _NavData(LucideIcons.house,        lang.t('nav_home')),
            _NavData(LucideIcons.package,      lang.t('nav_orders')),
            _NavData(LucideIcons.squarePlus,   lang.t('nav_add')),
            _NavData(LucideIcons.activity,     lang.t('nav_stats')),
            _NavData(LucideIcons.user,         lang.t('nav_profile')),
          ]
        : [
            _NavData(LucideIcons.house,        lang.t('nav_home')),
            _NavData(LucideIcons.layoutGrid,   lang.t('nav_browse')),
            _NavData(LucideIcons.shoppingCart, lang.t('nav_cart')),
            _NavData(LucideIcons.bell,         lang.t('nav_alerts')),
            _NavData(LucideIcons.user,         lang.t('nav_profile')),
          ];

    return Container(
      height: 56,
      decoration: BoxDecoration(
        color: AppColors.card,
        border: Border(top: BorderSide(color: AppColors.border)),
      ),
      child: Row(
        children: List.generate(items.length, (i) {
          final active = i == currentIndex;
          return Expanded(
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: () => onTap(i),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    items[i].iconData,
                    size: 20,
                    color: active ? AppColors.green : AppColors.greyDim,
                  ),
                  const SizedBox(height: 3),
                  Text(
                    items[i].label,
                    style: TextStyle(
                      fontSize: 7.5,
                      letterSpacing: 0.3,
                      color: active ? AppColors.green : AppColors.greyDim,
                    ),
                  ),
                  if (active)
                    Container(
                      margin: const EdgeInsets.only(top: 3),
                      width: 4, height: 4,
                      decoration: BoxDecoration(
                        color: AppColors.green,
                        shape: BoxShape.circle,
                      ),
                    ),
                ],
              ),
            ),
          );
        }),
      ),
    );
  }
}

class _NavData {
  final IconData iconData;
  final String label;
  const _NavData(this.iconData, this.label);
}
