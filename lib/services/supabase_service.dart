import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/product.dart';

class SupabaseService {
  static final SupabaseClient _supabase = Supabase.instance.client;

  // --- Auth ---
  static Future<AuthResponse> signUp(String email, String password, String fullName, String role, {String? storeName, String? address}) async {
    final response = await _supabase.auth.signUp(
      email: email,
      password: password,
      data: {
        'full_name': fullName,
        'role': role,
        if (storeName != null) 'store_name': storeName,
        if (address != null) 'address': address,
      },
    );
    return response;
  }

  static Future<AuthResponse> signIn(String email, String password) async {
    return await _supabase.auth.signInWithPassword(email: email, password: password);
  }

  static Future<void> signOut() async {
    await _supabase.auth.signOut();
  }

  static User? get currentUser => _supabase.auth.currentUser;

  // --- Products ---
  static Future<List<Product>> getProducts() async {
    final response = await _supabase.from('products').select('''
      *,
      profiles(store_name)
    ''').order('created_at', ascending: false);

    return (response as List).map((row) {
      return Product(
        id: row['id'] as String,
        name: row['name'] as String,
        price: (row['price'] as num).toDouble(),
        unit: row['unit'] as String,
        emoji: row['emoji'] as String,
        storeName: row['profiles']['store_name'] as String? ?? 'Unknown Store',
        distance: 1.5, // Dummy distance as geospatial queries require PostGIS
        stockStatus: (row['stock_quantity'] as num) > 5 ? StockStatus.inStock : StockStatus.lowStock,
        description: row['description'] as String? ?? '',
        gradientStart: row['gradient_start'] as String,
        gradientEnd: row['gradient_end'] as String,
        category: row['category'] as String,
      );
    }).toList();
  }

  static Future<void> addProduct(Map<String, dynamic> productData) async {
    if (currentUser == null) throw Exception('Not logged in');
    
    productData['retailer_id'] = currentUser!.id;
    await _supabase.from('products').insert(productData);
  }

  static Future<void> deleteProduct(String productId) async {
    if (currentUser == null) throw Exception('Not logged in');
    
    await _supabase.from('products')
      .delete()
      .match({'id': productId, 'retailer_id': currentUser!.id});
  }

  // --- Orders ---
  static Future<void> placeOrder(double totalAmount, String deliveryType, String? deliveryAddress, List<Map<String, dynamic>> orderItems) async {
    if (currentUser == null) throw Exception('Not logged in');

    // Group items by retailer
    // Assuming a simplified model where one order = one retailer for now, or we'd split into multiple orders.
    // For this example, we assume all items belong to a single retailer.
    if (orderItems.isEmpty) return;

    // We'll need the retailer_id. In a real app, you'd fetch this from the product or pass it along.
    // Here we're mocking it with a generic approach.
    
    // final orderResponse = await _supabase.from('orders').insert({
    //   'customer_id': currentUser!.id,
    //   'retailer_id': orderItems.first['retailer_id'], 
    //   'total_amount': totalAmount,
    //   'delivery_type': deliveryType,
    //   'delivery_address': deliveryAddress,
    // }).select().single();
    // 
    // for (var item in orderItems) {
    //   item['order_id'] = orderResponse['id'];
    // }
    // await _supabase.from('order_items').insert(orderItems);
  }
}
