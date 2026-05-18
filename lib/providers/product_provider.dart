import 'package:flutter/material.dart';
import '../models/product.dart';

class ProductProvider extends ChangeNotifier {
  final List<Product> _products = List.from(SampleProducts.nearby);

  List<Product> get products => _products;

  List<Product> getProductsByStore(String storeName) {
    return _products.where((p) => p.storeName == storeName).toList();
  }

  void addProduct(Product product) {
    _products.insert(0, product);
    notifyListeners();
  }

  void removeProduct(String id) {
    _products.removeWhere((p) => p.id == id);
    notifyListeners();
  }
}
