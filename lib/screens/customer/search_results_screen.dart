import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_theme.dart';
import '../../models/product.dart';
import '../../providers/cart_provider.dart';
import '../../providers/language_provider.dart';
import '../../widgets/bottom_nav_bar.dart';
import '../../widgets/entrance_animation.dart';
import '../../widgets/product_card.dart';
import '../../widgets/primary_button.dart';
import '../../widgets/category_chip.dart';
import '../../utils/snackbar_util.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

class SearchResultsScreen extends StatefulWidget {
  const SearchResultsScreen({super.key});

  @override
  State<SearchResultsScreen> createState() => _SearchResultsScreenState();
}

class _SearchResultsScreenState extends State<SearchResultsScreen> {
  String _query = '';
  final _filters = {
    '⚡ Nearby': true,
    '₹ Low Price': false,
    '✓ In Stock': false,
    '🌾 Organic': false,
    '⭐ 4.0+': false,
  };

  List<Product> get _filteredResults {
    return SampleProducts.nearby.where((p) {
      // Search query filter
      if (_query.isNotEmpty && !p.name.toLowerCase().contains(_query.toLowerCase())) {
        return false;
      }
      
      // Chip filters
      if (_filters['⚡ Nearby']! && p.distance > 5.0) return false;
      if (_filters['₹ Low Price']! && p.price >= 50) return false;
      if (_filters['✓ In Stock']! && p.stockStatus == StockStatus.outOfStock) return false;
      if (_filters['🌾 Organic']! && !p.name.toLowerCase().contains('organic') && !p.description.toLowerCase().contains('organic')) return false;
      if (_filters['⭐ 4.0+']! && p.rating < 4.0) return false;

      return true;
    }).toList();
  }

  Widget _sortOption(IconData icon, String label, bool active) => Padding(
    padding: const EdgeInsets.only(bottom: 12),
    child: Row(children: [
      Icon(icon, size: 16, color: active ? AppColors.green : AppColors.grey),
      const SizedBox(width: 12),
      Text(label, style: AppTheme.bodyMD.copyWith(color: active ? AppColors.white : AppColors.grey)),
      const Spacer(),
      if (active) Icon(LucideIcons.check, size: 16, color: AppColors.green),
    ]),
  );

  @override
  Widget build(BuildContext context) {
    final cart = context.read<CartProvider>();
    final lang = context.watch<LanguageProvider>();
    final results = _filteredResults;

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
                              onChanged: (val) => setState(() => _query = val),
                            ),
                          ),
                          if (_query.isNotEmpty)
                            GestureDetector(
                              onTap: () => setState(() => _query = ''),
                              child: Icon(LucideIcons.x, size: 16, color: AppColors.greyDim),
                            ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  GestureDetector(
                    onTap: () {
                      showModalBottomSheet(
                        context: context,
                        backgroundColor: AppColors.card,
                        shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
                        builder: (context) => Container(
                          padding: const EdgeInsets.all(20),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('Sort & Filter', style: AppTheme.headingSM),
                              const SizedBox(height: 20),
                              Text('SORT BY', style: AppTheme.label),
                              const SizedBox(height: 12),
                              _sortOption(LucideIcons.arrowDownNarrowWide, 'Price: Low to High', false),
                              _sortOption(LucideIcons.arrowUpNarrowWide, 'Price: High to Low', false),
                              _sortOption(LucideIcons.mapPin, 'Distance: Nearest First', true),
                              const SizedBox(height: 20),
                              PrimaryButton(label: 'Apply Filters', fontSize: 12, onTap: () => Navigator.pop(context)),
                            ],
                          ),
                        ),
                      );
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

                    // Results
                    Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          RichText(
                            text: TextSpan(
                              style: AppTheme.bodyXS,
                              children: [
                                TextSpan(text: '${results.length} ${lang.t('results_for')} '),
                                TextSpan(
                                  text: '"${_query.isEmpty ? 'everything' : _query}"',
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
                    ),
                    if (results.isEmpty)
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 40),
                        child: Center(
                          child: Text('No results found', style: AppTheme.bodyMD),
                        ),
                      )
                    else
                      ...List.generate(results.length, (i) {
                        final p = results[i];
                        return EntranceAnimation(
                          delay: Duration(milliseconds: 100 * i),
                          offset: const Offset(0, 0.1),
                          child: ProductCard(
                            product: p,
                            showRating: true,
                            onTap: () => Navigator.pushNamed(
                                context, '/product_detail', arguments: p),
                            onAddCart: () {
                              cart.addProduct(p);
                              CustomSnackBar.show(context, '${p.name} ${lang.t('added_to_cart')}');
                            },
                          ),
                        );
                      }),
                  ],
                ),
              ),
            ),

            BottomNavBar(
              currentIndex: 1,
              onTap: (i) {
                if (i == 0) Navigator.pushReplacementNamed(context, '/customer_home');
                if (i == 2) Navigator.pushNamed(context, '/cart');
                if (i == 3) Navigator.pushNamed(context, '/order_tracking');
                if (i == 4) Navigator.pushNamed(context, '/profile');
              },
            ),
          ],
        ),
      ),
    );
  }
}
