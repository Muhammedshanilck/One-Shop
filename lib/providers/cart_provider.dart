import 'package:flutter/foundation.dart';
import '../models/cart_item.dart';

class CartProvider with ChangeNotifier {
  final Map<String, CartItem> _items = {};

  Map<String, CartItem> get items => {
        ..._items
      };

  int get itemCount => _items.values.fold(0, (sum, i) => sum + i.quantity);

  double get totalAmount => _items.values.fold(0.0, (sum, i) => sum + i.price * i.quantity);

  void addItem(
    String productId,
    String title,
    double price,
    String imageUrl,
  ) {
    if (_items.containsKey(productId)) {
      _items[productId]!.quantity += 1;
    } else {
      _items[productId] = CartItem(
        id: DateTime.now().toIso8601String(),
        productId: productId,
        title: title,
        price: price,
        imageUrl: imageUrl,
        quantity: 1,
      );
    }
    notifyListeners();
  }

  void removeItem(String productId) {
    _items.remove(productId);
    notifyListeners();
  }

  void clear() {
    _items.clear();
    notifyListeners();
  }
}
