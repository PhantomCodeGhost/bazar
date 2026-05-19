import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_theme.dart';
import '../../providers/auth_provider.dart';
import '../../providers/language_provider.dart';
import '../../widgets/bottom_nav_bar.dart';
import '../../widgets/entrance_animation.dart';
import '../../models/shop.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

class CustomerHomeScreen extends StatefulWidget {
  const CustomerHomeScreen({super.key});

  @override
  State<CustomerHomeScreen> createState() => _CustomerHomeScreenState();
}

class _CustomerHomeScreenState extends State<CustomerHomeScreen> {
  final int _navIndex = 0;

  void _onNavTap(int i) {
    switch (i) {
      case 0: break;
      case 1: Navigator.pushNamed(context, '/search'); break;
      case 2: Navigator.pushNamed(context, '/cart'); break;
      case 3: Navigator.pushNamed(context, '/order_tracking'); break;
      case 4: Navigator.pushNamed(context, '/profile'); break;
    }
  }

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();
    final lang = context.watch<LanguageProvider>();

    return Scaffold(
      backgroundColor: AppColors.bg,
      body: SafeArea(
        child: Column(
          children: [
            // ── App bar ─────────────────────────────────────────
            Padding(
              padding: const EdgeInsets.fromLTRB(14, 8, 14, 6),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(lang.t('greeting_morning'),
                          style: AppTheme.bodyXS.copyWith(fontSize: 10)),
                        const SizedBox(height: 2),
                        Row(
                          children: [
                            Text(auth.location,
                              style: AppTheme.bodyMD.copyWith(
                                fontWeight: FontWeight.w600)),
                            Text(' ▾',
                              style: AppTheme.tiny.copyWith(
                                color: AppColors.green, fontSize: 9)),
                          ],
                        ),
                      ],
                    ),
                  ),
                  Stack(
                    clipBehavior: Clip.none,
                    children: [
                      _IconBtn(
                        iconData: LucideIcons.bell,
                        onTap: () => Navigator.pushNamed(context, '/notifications'),
                      ),
                      Positioned(
                        top: -2, right: -2,
                        child: Container(
                          width: 8, height: 8,
                          decoration: BoxDecoration(
                            color: AppColors.green,
                            shape: BoxShape.circle,
                            border: Border.all(color: AppColors.bg),
                            boxShadow: [
                              BoxShadow(
                                color: AppColors.greenAlpha(0.5),
                                blurRadius: 4,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            // ── Content ─────────────────────────────────────────
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Search bar
                    GestureDetector(
                      onTap: () => Navigator.pushNamed(context, '/search'),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14, vertical: 10),
                        margin: const EdgeInsets.only(bottom: 12),
                        decoration: BoxDecoration(
                          color: AppColors.cardHi,
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(color: AppColors.border),
                        ),
                        child: Row(
                          children: [
                            const Icon(LucideIcons.search,
                              size: 18, color: AppColors.green),
                            const SizedBox(width: 10),
                            Text(lang.t('search_placeholder'),
                              style: AppTheme.bodyMD.copyWith(
                                color: AppColors.grey)),
                          ],
                        ),
                      ),
                    ),

                    // Promo banner
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14, vertical: 13),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(16),
                        gradient: LinearGradient(
                          colors: [
                            AppColors.greenAlpha(0.12),
                            AppColors.tealAlpha(0.07),
                          ],
                        ),
                        border: Border.all(color: AppColors.greenAlpha(0.25)),
                      ),
                      child: Row(
                        children: [
                          const Icon(LucideIcons.partyPopper,
                            size: 28, color: AppColors.amber),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text('Fresh Harvest Sale!',
                                  style: AppTheme.bodyMD.copyWith(
                                    fontWeight: FontWeight.w600,
                                    color: AppColors.green)),
                                Text('Up to 30% off on seasonal vegs',
                                  style: AppTheme.bodyXS.copyWith(
                                    color: AppColors.teal)),
                              ],
                            ),
                          ),
                          Text(lang.t('shop'),
                            style: AppTheme.bodyXS.copyWith(
                              color: AppColors.green,
                              fontWeight: FontWeight.w600)),
                        ],
                      ),
                    ),
                    const SizedBox(height: 18),

                    Text('NEARBY SHOPS', style: AppTheme.label),
                    const SizedBox(height: 12),

                    // Shop Grid
                    LayoutBuilder(
                      builder: (context, constraints) {
                        final crossAxisCount = constraints.maxWidth > 600 ? 3 : 2;
                        return GridView.builder(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: crossAxisCount,
                            crossAxisSpacing: 10,
                            mainAxisSpacing: 10,
                            childAspectRatio: 0.85,
                          ),
                          itemCount: SampleShops.nearby.length,
                          itemBuilder: (context, i) {
                            final shop = SampleShops.nearby[i];
                            return EntranceAnimation(
                              delay: Duration(milliseconds: 100 * i),
                              offset: const Offset(0, 0.1),
                              child: GestureDetector(
                                onTap: () => Navigator.pushNamed(context, '/shop_detail', arguments: shop),
                                child: Container(
                                  decoration: BoxDecoration(
                                    color: AppColors.card,
                                    borderRadius: BorderRadius.circular(16),
                                    border: Border.all(color: AppColors.border),
                                  ),
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Container(
                                        width: 50, height: 50,
                                        decoration: BoxDecoration(
                                          color: AppColors.cardHi,
                                          shape: BoxShape.circle,
                                          border: Border.all(color: AppColors.border),
                                        ),
                                        child: Center(child: Text(shop.imageEmoji, style: const TextStyle(fontSize: 24))),
                                      ),
                                      const SizedBox(height: 10),
                                      Text(shop.name, style: AppTheme.bodyMD.copyWith(fontWeight: FontWeight.w600, color: AppColors.white)),
                                      const SizedBox(height: 4),
                                      Row(
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        children: [
                                          const Icon(LucideIcons.star, size: 10, color: AppColors.green),
                                          const SizedBox(width: 4),
                                          Text('${shop.rating}', style: AppTheme.tiny.copyWith(color: AppColors.green, fontWeight: FontWeight.w600)),
                                          const SizedBox(width: 4),
                                          Text('(${shop.reviews})', style: AppTheme.tiny),
                                        ],
                                      ),
                                      const SizedBox(height: 4),
                                      Text('${shop.distance} km away', style: AppTheme.tiny.copyWith(fontSize: 9)),
                                    ],
                                  ),
                                ),
                              ),
                            );
                          },
                        );
                      },
                    ),
                    const SizedBox(height: 16),
                  ],
                ),
              ),
            ),

            BottomNavBar(
              currentIndex: _navIndex,
              onTap: _onNavTap,
            ),
          ],
        ),
      ),
    );
  }
}

class _IconBtn extends StatelessWidget {
  final IconData iconData;
  final VoidCallback onTap;
  const _IconBtn({required this.iconData, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 32, height: 32,
        decoration: BoxDecoration(
          color: AppColors.card,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: AppColors.border),
        ),
        child: Center(child: Icon(iconData, size: 16, color: AppColors.white)),
      ),
    );
  }
}
