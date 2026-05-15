import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_theme.dart';
import '../../models/product.dart';
import '../../providers/cart_provider.dart';
import '../../providers/language_provider.dart';
import '../../widgets/bottom_nav_bar.dart';
import '../../widgets/product_card.dart';
import '../../widgets/category_chip.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

class SearchResultsScreen extends StatefulWidget {
  const SearchResultsScreen({super.key});

  @override
  State<SearchResultsScreen> createState() => _SearchResultsScreenState();
}

class _SearchResultsScreenState extends State<SearchResultsScreen> {
  final _filters = {
    '⚡ Nearby': true,
    '₹ Low Price': true,
    '✓ In Stock': false,
    '🌾 Organic': false,
    '⭐ 4.0+': false,
  };

  @override
  Widget build(BuildContext context) {
    final cart = context.read<CartProvider>();
    final lang = context.watch<LanguageProvider>();

    return Scaffold(
      backgroundColor: AppColors.bg,
      body: SafeArea(
        child: Column(
          children: [
            // App bar with search
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Icon(LucideIcons.chevronLeft,
                        color: AppColors.grey, size: 24),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 8),
                      decoration: BoxDecoration(
                        color: AppColors.cardHi,
                        borderRadius: BorderRadius.circular(12),
                        border:
                            Border.all(color: AppColors.greenAlpha(0.4)),
                      ),
                      child: Row(
                        children: [
                          Icon(LucideIcons.search, size: 16, color: AppColors.green),
                          const SizedBox(width: 8),
                          Expanded(
                            child: TextField(
                              autofocus: true,
                              style: AppTheme.bodyMD.copyWith(color: AppColors.white),
                              decoration: InputDecoration(
                                hintText: lang.t('search_placeholder'),
                                hintStyle: AppTheme.bodyMD.copyWith(color: AppColors.grey),
                                isDense: true,
                                contentPadding: EdgeInsets.zero,
                                border: InputBorder.none,
                              ),
                              onChanged: (val) {
                                // TODO: filter logic
                              },
                            ),
                          ),
                          GestureDetector(
                            onTap: () => Navigator.pop(context),
                            child: Icon(LucideIcons.x, size: 16, color: AppColors.greyDim),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  GestureDetector(
                    onTap: () {
                      // Filter panel
                    },
                    child: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: AppColors.card,
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: AppColors.border),
                      ),
                      child: Icon(LucideIcons.slidersHorizontal, size: 16, color: AppColors.green),
                    ),
                  ),
                ],
              ),
            ),

            // Content
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 14),
                child: Column(
                  children: [
                    // Filter chips
                    SizedBox(
                      height: 28,
                      child: ListView(
                        scrollDirection: Axis.horizontal,
                        children: _filters.entries
                            .map((e) => Padding(
                                  padding:
                                      const EdgeInsets.only(right: 6),
                                  child: FilterChipWidget(
                                    label: e.key,
                                    isOn: e.value,
                                    onTap: () => setState(() =>
                                        _filters[e.key] =
                                            !_filters[e.key]!),
                                  ),
                                ))
                            .toList(),
                      ),
                    ),
                    const SizedBox(height: 10),

                    // Results count
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        RichText(
                          text: TextSpan(
                            style: AppTheme.bodyXS,
                            children: [
                              TextSpan(text: '3 ${lang.t('results_for')} '),
                              TextSpan(
                                text: '"tomatoes"',
                                style: AppTheme.bodyXS
                                    .copyWith(color: AppColors.white),
                              ),
                            ],
                          ),
                        ),
                        Text(lang.t('sort'),
                            style: AppTheme.tiny
                                .copyWith(color: AppColors.green)),
                      ],
                    ),
                    const SizedBox(height: 10),

                    // Results — filtered by delivery radius
                    ...SampleProducts.searchResults
                        .where((p) => p.distance <= 4.0)
                        .map((p) => ProductCard(
                          product: p,
                          showRating: true,
                          onTap: () => Navigator.pushNamed(
                              context, '/product_detail'),
                          onAddCart: () {
                            cart.addProduct(p);
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text('${p.name} ${lang.t('added_to_cart')}', style: TextStyle(color: AppColors.snackText)),
                                backgroundColor: AppColors.snackBg,
                                duration: const Duration(seconds: 1),
                                behavior: SnackBarBehavior.floating,
                                margin: const EdgeInsets.only(bottom: 90, left: 14, right: 14),
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                              ),
                            );
                          },
                        )),
                  ],
                ),
              ),
            ),

            BottomNavBar(
              currentIndex: 1,
              onTap: (i) {
                if (i == 0) Navigator.pushReplacementNamed(context, '/customer_home');
                if (i == 2) Navigator.pushNamed(context, '/cart');
                if (i == 3) Navigator.pushNamed(context, '/notifications');
                if (i == 4) Navigator.pushNamed(context, '/profile');
              },
            ),
          ],
        ),
      ),
    );
  }
}
