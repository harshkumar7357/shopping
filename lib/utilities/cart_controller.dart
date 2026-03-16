import 'package:flutter/material.dart';
import '../screens/homepage.dart';


class CartController extends ChangeNotifier{
  final List<Product> _cartItems = [];

  List<Product> get cartItems => _cartItems;
  int get itemCount => _cartItems.length;

  double get totalPrice => _cartItems.fold(0, (sum, item) => sum + item.price);

  void addToCart(Product product) {
    if (!_cartItems.contains(product)) {
      _cartItems.add(product);
      notifyListeners();
    }
  }

  void removeFromCart(Product product) {
    _cartItems.remove(product);
    notifyListeners();
  }

  void clearCart() {
    _cartItems.clear();
    notifyListeners();

  }
}