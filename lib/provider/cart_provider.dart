import 'package:flutter/material.dart';

class CartItem {
  final String id;
  final String name;
  final String price;
  final String image;
  final int quantity;
  final String? storeName;

  CartItem({
    required this.id,
    required this.name,
    required this.price,
    required this.image,
    this.quantity = 1,
    this.storeName,
  });

  CartItem copyWith({int? quantity}) {
    return CartItem(
      id: id,
      name: name,
      price: price,
      image: image,
      quantity: quantity ?? this.quantity,
      storeName: storeName,
    );
  }
}

class CartProvider extends ChangeNotifier {
  List<CartItem> _items = [];

  List<CartItem> get items => _items;

  int get itemCount => _items.fold(0, (sum, item) => sum + item.quantity);

  double get subtotal {
    return _items.fold(0, (sum, item) {
      double price = double.tryParse(item.price) ?? 0;
      return sum + (price * item.quantity);
    });
  }

  double get deliveryFee => 15.0;
  double get tax => subtotal * 0.15; // 15% VAT
  double get discount => _discountAmount;

  double get total => subtotal + deliveryFee + tax - discount;

  double _discountAmount = 0;
  String _appliedCoupon = '';

  String get appliedCoupon => _appliedCoupon;

  bool get hasItems => _items.isNotEmpty;

  void addItem(CartItem item) {
    final existingIndex = _items.indexWhere((i) => i.id == item.id);
    if (existingIndex != -1) {
      _items[existingIndex] = _items[existingIndex].copyWith(
        quantity: _items[existingIndex].quantity + 1,
      );
    } else {
      _items.add(item);
    }
    notifyListeners();
  }

  void updateQuantity(String id, int newQuantity) {
    final index = _items.indexWhere((i) => i.id == id);
    if (index != -1) {
      if (newQuantity <= 0) {
        _items.removeAt(index);
      } else {
        _items[index] = _items[index].copyWith(quantity: newQuantity);
      }
      notifyListeners();
    }
  }

  void removeItem(String id) {
    _items.removeWhere((item) => item.id == id);
    notifyListeners();
  }

  bool applyCoupon(String code) {
    if (code.toUpperCase() == 'SAVE20') {
      _discountAmount = subtotal * 0.2;
      _appliedCoupon = code.toUpperCase();
      notifyListeners();
      return true;
    } else if (code.toUpperCase() == 'SAVE10') {
      _discountAmount = subtotal * 0.1;
      _appliedCoupon = code.toUpperCase();
      notifyListeners();
      return true;
    }
    return false;
  }

  void removeCoupon() {
    _discountAmount = 0;
    _appliedCoupon = '';
    notifyListeners();
  }

  void clearCart() {
    _items.clear();
    _discountAmount = 0;
    _appliedCoupon = '';
    notifyListeners();
  }
}
