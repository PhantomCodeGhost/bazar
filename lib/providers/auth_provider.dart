import 'package:flutter/material.dart';

enum UserRole { customer, retailer }

class AuthProvider extends ChangeNotifier {
  UserRole _role = UserRole.customer;
  bool _isLoggedIn = false;

  UserRole get role => _role;
  bool get isLoggedIn => _isLoggedIn;
  bool get isCustomer => _role == UserRole.customer;
  bool get isRetailer => _role == UserRole.retailer;

  String get userName => isCustomer ? 'Priya' : 'Ramesh';
  String get fullName => isCustomer ? 'Priya Sharma' : 'Ramesh Kumar';
  String get greeting => isCustomer ? 'Good morning, Priya 👋' : 'Namaste, Ramesh 🌾';
  String get location => isCustomer ? '📍 Pune, MH' : 'Ramesh Organic Farm';

  void setRole(UserRole role) {
    _role = role;
    notifyListeners();
  }

  void login() {
    _isLoggedIn = true;
    notifyListeners();
  }

  void logout() {
    _isLoggedIn = false;
    notifyListeners();
  }
}
