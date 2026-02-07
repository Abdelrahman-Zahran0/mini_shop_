import 'package:flutter/material.dart';
import 'product.dart';

class CartProvider extends ChangeNotifier {
  final List<Product> _items = [];

  List<Product> get items => _items;

  int get count => _items.length;

  double get totalPrice => _items.fold(0, (total, item) => total + item.price);

  bool contains(int id) {
    return _items.any((item) => item.id == id);
  }

  void toggle(Product product) {
    if (contains(product.id)) {
      remove(product.id);
    } else {
      add(product);
    }
  }

  void add(Product item) {
    _items.add(item);
    notifyListeners();
  }

  void remove(int id) {
    _items.removeWhere((item) => item.id == id);
    notifyListeners();
  }

  void clear() {
    _items.clear();
    notifyListeners();
  }
}
