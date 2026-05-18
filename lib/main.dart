import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import 'theme/app_theme.dart';
import 'providers/auth_provider.dart';
import 'providers/cart_provider.dart';
import 'providers/language_provider.dart';
import 'providers/theme_provider.dart';
import 'providers/saved_products_provider.dart';
import 'providers/product_provider.dart';

import 'screens/splash_screen.dart';
import 'screens/language_select_screen.dart';
import 'screens/role_select_screen.dart';
import 'screens/login_screen.dart';
import 'screens/register_screen.dart';
import 'screens/customer/customer_home_screen.dart';
import 'screens/customer/search_results_screen.dart';
import 'screens/customer/product_detail_screen.dart';
import 'screens/customer/cart_screen.dart';
import 'screens/customer/checkout_screen.dart';
import 'screens/customer/order_success_screen.dart';
import 'screens/customer/order_tracking_screen.dart';
import 'screens/customer/addresses_screen.dart';
import 'screens/customer/saved_products_screen.dart';
import 'screens/customer/shop_detail_screen.dart';
import 'models/shop.dart';
import 'screens/retailer/retailer_dashboard.dart';
import 'screens/retailer/add_product_screen.dart';
import 'screens/retailer/manage_orders_screen.dart';
import 'screens/retailer/transaction_history_screen.dart';
import 'screens/notifications_screen.dart';
import 'screens/profile_screen.dart';
import 'screens/empty_state_screen.dart';
import 'screens/loading_screen.dart';
import 'screens/error_state_screen.dart';

import 'package:supabase_flutter/supabase_flutter.dart';
import 'core/supabase_config.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  if (SupabaseConfig.supabaseUrl != 'YOUR_SUPABASE_URL_HERE') {
    await Supabase.initialize(
      url: SupabaseConfig.supabaseUrl,
      anonKey: SupabaseConfig.supabaseAnonKey,
    );
  }

  SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
    statusBarColor: Colors.transparent,
    statusBarIconBrightness: Brightness.light,
    systemNavigationBarColor: Color(0xFF121212),
  ));
  runApp(const BazarOnlineApp());
}

class BazarOnlineApp extends StatelessWidget {
  const BazarOnlineApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        ChangeNotifierProvider(create: (_) => CartProvider()),
        ChangeNotifierProvider(create: (_) => LanguageProvider()),
        ChangeNotifierProvider(create: (_) => ThemeProvider()),
        ChangeNotifierProvider(create: (_) => SavedProductsProvider()),
        ChangeNotifierProvider(create: (_) => ProductProvider()),
      ],
      child: Consumer<ThemeProvider>(
        builder: (context, theme, child) {
          return MaterialApp(
            title: 'Bazar Online',
            debugShowCheckedModeBanner: false,
            theme: AppTheme.themeData,
            initialRoute: '/',
            routes: {
              '/':                    (_) => const SplashScreen(),
              '/language':            (_) => const LanguageSelectScreen(),
              '/role':                (_) => const RoleSelectScreen(),
              '/login':               (_) => const LoginScreen(),
              '/register':            (_) => const RegisterScreen(),
              '/customer_home':       (_) => const CustomerHomeScreen(),
              '/search':              (_) => const SearchResultsScreen(),
              '/product_detail':      (_) => const ProductDetailScreen(),
              '/cart':                (_) => const CartScreen(),
              '/checkout':            (_) => const CheckoutScreen(),
              '/order_success':       (_) => const OrderSuccessScreen(),
              '/order_tracking':      (_) => const OrderTrackingScreen(),
              '/addresses':           (_) => const AddressesScreen(),
              '/saved_products':      (_) => const SavedProductsScreen(),
              '/shop_detail':         (context) => ShopDetailScreen(shop: ModalRoute.of(context)!.settings.arguments as Shop),
              '/retailer_home':       (_) => const RetailerDashboard(),
              '/add_product':         (_) => const AddProductScreen(),
              '/manage_orders':       (_) => const ManageOrdersScreen(),
              '/transaction_history': (_) => const TransactionHistoryScreen(),
              '/notifications':       (_) => const NotificationsScreen(),
              '/profile':             (_) => const ProfileScreen(),
              '/empty':               (_) => const EmptyStateScreen(),
              '/loading':             (_) => const LoadingScreen(),
              '/error':               (_) => const ErrorStateScreen(),
            },
          );
        },
      ),
    );
  }
}
