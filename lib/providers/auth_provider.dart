import 'package:flutter/material.dart';

enum UserRole { customer, retailer }

class AuthProvider extends ChangeNotifier {
  UserRole _role = UserRole.customer;
  bool _isLoggedIn = false;

  // ── Customer editable profile ──────────────────────────
  String _customerFullName = 'Priya Sharma';
  String _customerEmail    = 'priya@gmail.com';
  String _customerPhone    = '98765 43210';
  String? _profileImagePath;

  // ── Retailer editable profile ──────────────────────────
  String _retailerFullName = 'Ramesh Kumar';
  String _retailerEmail    = 'ramesh@farm.com';
  String _retailerPhone    = '94567 12345';
  String _retailerStoreName = 'Ramesh Organic Farm';
  String _upiId            = 'ramesh.farm@upi';

  // ── Static UPI map for all known stores ───────────────
  static const Map<String, String> storeUpiIds = {
    'Ramesh Farm'        : 'ramesh.farm@upi',
    'Ramesh Organic Farm': 'ramesh.farm@upi',
    'Singh Store'        : 'singh.store@upi',
    'Patel Kirana'       : 'patel.kirana@upi',
    'Gokul Dairy'        : 'gokul.dairy@upi',
    'Green Valley'       : 'greenvalley.agro@upi',
    'Sharma Agro'        : 'sharma.agro@upi',
    'Kashmir Direct'     : 'kashmir.direct@upi',
    'Ratnagiri Direct'   : 'ratnagiri.direct@upi',
    'Nashik Vineyards'   : 'nashik.vineyards@upi',
    'Kolhapur Farm'      : 'kolhapur.farm@upi',
  };

  // ── Getters ────────────────────────────────────────────
  UserRole get role     => _role;
  bool get isLoggedIn   => _isLoggedIn;
  bool get isCustomer   => _role == UserRole.customer;
  bool get isRetailer   => _role == UserRole.retailer;

  String get fullName   => isCustomer ? _customerFullName : _retailerFullName;
  String get email      => isCustomer ? _customerEmail    : _retailerEmail;
  String get phone      => isCustomer ? _customerPhone    : _retailerPhone;
  String get storeName  => _retailerStoreName;
  String? get profileImage => _profileImagePath;

  String get userName   => isCustomer ? _customerFullName.split(' ').first : _retailerFullName.split(' ').first;
  String get greeting   => isCustomer ? 'Good morning, $userName 👋' : 'Namaste, $userName 🌾';
  String get location   => isCustomer ? '📍 Pune, MH' : _retailerStoreName;
  String get upiId      => _upiId;

  /// Returns UPI ID for a given store name.
  /// If the store is the current retailer's store, uses their live UPI.
  String getStoreUpi(String storeName) {
    if (isRetailer && storeName == _retailerStoreName) return _upiId;
    return storeUpiIds[storeName] ??
        '${storeName.toLowerCase().replaceAll(' ', '.')}@upi';
  }

  // ── Mutators ───────────────────────────────────────────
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

  void setUpiId(String newId) {
    _upiId = newId;
    notifyListeners();
  }

  void updateProfile({
    String? fullName,
    String? email,
    String? phone,
    String? upiId,
    String? storeName,
    String? profileImage,
  }) {
    if (profileImage != null) _profileImagePath = profileImage;
    if (isCustomer) {
      if (fullName != null && fullName.isNotEmpty) _customerFullName = fullName;
      if (email    != null && email.isNotEmpty)    _customerEmail    = email;
      if (phone    != null && phone.isNotEmpty)    _customerPhone    = phone;
    } else {
      if (fullName  != null && fullName.isNotEmpty)  _retailerFullName  = fullName;
      if (email     != null && email.isNotEmpty)     _retailerEmail     = email;
      if (phone     != null && phone.isNotEmpty)     _retailerPhone     = phone;
      if (storeName != null && storeName.isNotEmpty) _retailerStoreName = storeName;
      if (upiId     != null && upiId.isNotEmpty)     _upiId             = upiId;
    }
    notifyListeners();
  }
}
