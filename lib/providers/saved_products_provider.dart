import 'package:flutter/material.dart';
import '../models/product.dart';

class SavedProductsProvider extends ChangeNotifier {
  final List<Product> _savedProducts = [];

  List<Product> get savedProducts => List.unmodifiable(_savedProducts);
  int get count => _savedProducts.length;

  bool isSaved(String productId) =>
      _savedProducts.any((p) => p.id == productId);

  /// Toggles saved state. Returns true if product was added, false if removed.
  bool toggle(Product product) {
    if (isSaved(product.id)) {
      _savedProducts.removeWhere((p) => p.id == product.id);
      notifyListeners();
      return false;
    } else {
      _savedProducts.add(product);
      notifyListeners();
      return true;
    }
  }

  void remove(String productId) {
    _savedProducts.removeWhere((p) => p.id == productId);
    notifyListeners();
  }
}
