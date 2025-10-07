import 'package:flutter/material.dart';
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/cart_item.dart';
import '../models/product.dart';
import 'data_service.dart';

class CartService extends ChangeNotifier {
  static const String _cartKey = 'cart';
  List<CartItem> _items = [];
  String? _appliedCoupon;

  List<CartItem> get items => List.unmodifiable(_items);
  String? get appliedCoupon => _appliedCoupon;

  int get itemCount => _items.fold(0, (sum, item) => sum + item.quantity);

  double get subtotal => _items.fold(0.0, (sum, item) => sum + item.totalPrice);

  double get discount {
    if (_appliedCoupon == null) return 0.0;
    final coupons = DataService.getCoupons();
    final discountRate = coupons[_appliedCoupon] ?? 0.0;
    return subtotal * discountRate;
  }

  double get shipping {
    final subtotalAfterDiscount = subtotal - discount;
    return subtotalAfterDiscount >= 50.0 ? 0.0 : 5.0;
  }

  double get total => subtotal - discount + shipping;

  Future<void> loadCart() async {
    final prefs = await SharedPreferences.getInstance();
    final cartJson = prefs.getString(_cartKey);
    
    if (cartJson != null) {
      final List<dynamic> cartList = json.decode(cartJson);
      _items = cartList.map((json) => CartItem.fromJson(json)).toList();
      notifyListeners();
    }
  }

  Future<void> _saveCart() async {
    final prefs = await SharedPreferences.getInstance();
    final cartJson = json.encode(_items.map((item) => item.toJson()).toList());
    await prefs.setString(_cartKey, cartJson);
  }

  void addItem(Product product, {int quantity = 1}) {
    final existingIndex = _items.indexWhere((item) => item.product.id == product.id);
    
    if (existingIndex >= 0) {
      _items[existingIndex].quantity += quantity;
    } else {
      _items.add(CartItem(product: product, quantity: quantity));
    }
    
    _saveCart();
    notifyListeners();
  }

  void removeItem(String productId) {
    _items.removeWhere((item) => item.product.id == productId);
    _saveCart();
    notifyListeners();
  }

  void updateQuantity(String productId, int quantity) {
    final index = _items.indexWhere((item) => item.product.id == productId);
    if (index >= 0) {
      if (quantity <= 0) {
        removeItem(productId);
      } else {
        _items[index].quantity = quantity;
        _saveCart();
        notifyListeners();
      }
    }
  }

  void clearCart() {
    _items.clear();
    _appliedCoupon = null;
    _saveCart();
    notifyListeners();
  }

  bool applyCoupon(String couponCode) {
    final coupons = DataService.getCoupons();
    if (coupons.containsKey(couponCode)) {
      _appliedCoupon = couponCode;
      notifyListeners();
      return true;
    }
    return false;
  }

  void removeCoupon() {
    _appliedCoupon = null;
    notifyListeners();
  }

  int getItemQuantity(String productId) {
    final item = _items.firstWhere(
      (item) => item.product.id == productId,
      orElse: () => CartItem(product: Product(
        id: '', name: '', description: '', price: 0, category: '', 
        unit: '', stock: 0, rating: 0, reviewCount: 0, imageUrl: '', isOnSale: false
      ), quantity: 0),
    );
    return item.quantity;
  }

  bool isInCart(String productId) {
    return _items.any((item) => item.product.id == productId);
  }
}