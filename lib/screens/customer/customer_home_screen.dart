import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_theme.dart';
import '../../models/product.dart';
import '../../providers/auth_provider.dart';
import '../../providers/cart_provider.dart';
import '../../providers/language_provider.dart';
import '../../widgets/bottom_nav_bar.dart';
import '../../widgets/product_card.dart';
import '../../widgets/category_chip.dart';
import '../../services/supabase_service.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

class CustomerHomeScreen extends StatefulWidget {
  const CustomerHomeScreen({super.key});

  @override
  State<CustomerHomeScreen> createState() => _CustomerHomeScreenState();
}

class _CustomerHomeScreenState extends State<CustomerHomeScreen> {
  final int _navIndex = 0;
  int _activeCat = 0;

  final categories = const [
    '🥬 All', '🌾 Grains', '🍎 Fruits', '🥛 Dairy', '🧅 Pulses', '🌿 Herbs',
  ];

  void _onNavTap(int i) {
    switch (i) {
      case 0: break; // already on home
      case 1: Navigator.pushNamed(context, '/search'); break;
      case 2: Navigator.pushNamed(context, '/cart'); break;
      case 3: Navigator.pushNamed(context, '/notifications'); break;
      case 4: Navigator.pushNamed(context, '/profile'); break;
    }
  }

  void _showSnack(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message, style: TextStyle(color: AppColors.snackText)),
        backgroundColor: AppColors.snackBg,
        duration: const Duration(seconds: 1),
        behavior: SnackBarBehavior.floating,
        margin: const EdgeInsets.only(bottom: 90, left: 14, right: 14),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();
    final cart = context.read<CartProvider>();
    final lang = context.watch<LanguageProvider>();

    return Scaffold(
      backgroundColor: AppColors.bg,
      body: SafeArea(
        child: Column(
          children: [
            // Home App Bar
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
                  _IconBtn(iconData: LucideIcons.globe, onTap: () => Navigator.pushNamed(context, '/profile')),
                  const SizedBox(width: 10),
                  Stack(
                    clipBehavior: Clip.none,
                    children: [
                      _IconBtn(
                        iconData: LucideIcons.bell,
                        onTap: () =>
                            Navigator.pushNamed(context, '/notifications'),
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

            // Content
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
                            const Icon(LucideIcons.search, size: 18, color: AppColors.green),
                            const SizedBox(width: 10),
                            Text(lang.t('search_placeholder'),
                                style: AppTheme.bodyMD
                                    .copyWith(color: AppColors.grey)),
                          ],
                        ),
                      ),
                    ),

                    // Category chips
                    SizedBox(
                      height: 30,
                      child: ListView.separated(
                        scrollDirection: Axis.horizontal,
                        itemCount: categories.length,
                        separatorBuilder: (_, __) => const SizedBox(width: 8),
                        itemBuilder: (_, i) => CategoryChip(
                          label: categories[i],
                          isActive: i == _activeCat,
                          onTap: () => setState(() => _activeCat = i),
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),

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
                        border:
                            Border.all(color: AppColors.greenAlpha(0.25)),
                      ),
                      child: Row(
                        children: [
                          const Icon(LucideIcons.partyPopper, size: 28, color: AppColors.amber),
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
                                    style: AppTheme.bodyXS
                                        .copyWith(color: AppColors.teal)),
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
                    const SizedBox(height: 14),

                    // Section label
                    Text(lang.t('nearby_products'), style: AppTheme.label),
                    const SizedBox(height: 8),

                    // Product list
                    FutureBuilder<List<Product>>(
                      future: SupabaseService.getProducts(),
                      builder: (context, snapshot) {
                        if (snapshot.connectionState == ConnectionState.waiting) {
                          return const Center(
                            child: Padding(
                              padding: EdgeInsets.all(20.0),
                              child: CircularProgressIndicator(color: AppColors.green),
                            ),
                          );
                        }
                        
                        var products = snapshot.data ?? [];
                        
                        // Fallback to sample data if Supabase is empty or fails
                        if (products.isEmpty || snapshot.hasError) {
                          products = SampleProducts.nearby;
                        }

                        // Filter out products outside delivery radius (e.g. 4.0 km)
                        products = products.where((p) => p.distance <= 4.0).toList();

                        // Filter by category if needed
                        final catName = categories[_activeCat].split(' ')[1];
                        if (catName != 'All') {
                          products = products.where((p) => p.category == catName).toList();
                        }

                        if (products.isEmpty) {
                          return Padding(
                            padding: const EdgeInsets.all(20.0),
                            child: Center(child: Text(lang.t('no_products'))),
                          );
                        }

                        return Column(
                          children: products.map((p) => ProductCard(
                            product: p,
                            onTap: () => Navigator.pushNamed(context, '/product_detail'),
                            onAddCart: () {
                              cart.addProduct(p);
                              _showSnack('${p.name} ${lang.t('added_to_cart')}');
                            },
                          )).toList(),
                        );
                      },
                    ),
                    const SizedBox(height: 16),
                  ],
                ),
              ),
            ),

            // Bottom Nav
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
        child: Center(
          child: Icon(iconData, size: 16, color: AppColors.white),
        ),
      ),
    );
  }
}
