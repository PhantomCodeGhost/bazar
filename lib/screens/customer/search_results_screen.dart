import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_theme.dart';
import '../../models/product.dart';
import '../../providers/cart_provider.dart';
import '../../widgets/bottom_nav_bar.dart';
import '../../widgets/product_card.dart';
import '../../widgets/category_chip.dart';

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
                    child: Text('‹',
                        style: AppTheme.headingSM
                            .copyWith(color: AppColors.grey, fontSize: 22)),
                  ),
                  const SizedBox(width: 6),
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 7),
                      decoration: BoxDecoration(
                        color: AppColors.cardHi,
                        borderRadius: BorderRadius.circular(12),
                        border:
                            Border.all(color: AppColors.greenAlpha(0.4)),
                      ),
                      child: TextField(
                        autofocus: true,
                        style: AppTheme.bodyMD.copyWith(color: AppColors.white),
                        decoration: InputDecoration(
                          hintText: 'Search products...',
                          hintStyle: AppTheme.bodyMD.copyWith(color: AppColors.grey),
                          prefixIcon: Icon(Icons.search, size: 16, color: AppColors.green),
                          suffixIcon: GestureDetector(
                            onTap: () => Navigator.pop(context),
                            child: Icon(Icons.close, size: 14, color: AppColors.greyDim),
                          ),
                          isDense: true,
                          contentPadding: const EdgeInsets.symmetric(vertical: 0),
                          border: InputBorder.none,
                        ),
                        onChanged: (val) {
                          // TODO: filter logic
                        },
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  const Text('⊟',
                      style:
                          TextStyle(fontSize: 13, color: AppColors.green)),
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
                              const TextSpan(text: '12 results for '),
                              TextSpan(
                                text: '"tomatoes"',
                                style: AppTheme.bodyXS
                                    .copyWith(color: AppColors.white),
                              ),
                            ],
                          ),
                        ),
                        Text('Sort ↕',
                            style: AppTheme.tiny
                                .copyWith(color: AppColors.green)),
                      ],
                    ),
                    const SizedBox(height: 10),

                    // Results
                    ...SampleProducts.searchResults.map((p) => ProductCard(
                          product: p,
                          showRating: true,
                          onTap: () => Navigator.pushNamed(
                              context, '/product_detail'),
                          onAddCart: () {
                            cart.addProduct(p);
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text('${p.name} added to cart', style: TextStyle(color: AppColors.snackText)),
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
