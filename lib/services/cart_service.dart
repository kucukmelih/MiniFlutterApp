import 'dart:collection';

import '../models/product.dart';

class CartItem {
  final Product product;
  int quantity;

  CartItem({
    required this.product,
    required this.quantity,
  });

  double get lineTotal => product.price * quantity;
}

class CartService {
  CartService._();

  static final CartService instance = CartService._();

  final LinkedHashMap<String, CartItem> _items = LinkedHashMap();

  List<CartItem> get items => List.unmodifiable(_items.values);

  void addProduct(Product product) {
    final key = _keyFor(product);
    final current = _items[key];

    if (current == null) {
      _items[key] = CartItem(product: product, quantity: 1);
      return;
    }

    current.quantity += 1;
  }

  void decreaseProduct(Product product) {
    final key = _keyFor(product);
    final current = _items[key];
    if (current == null) {
      return;
    }

    if (current.quantity <= 1) {
      _items.remove(key);
      return;
    }

    current.quantity -= 1;
  }

  void removeProduct(Product product) {
    _items.remove(_keyFor(product));
  }

  int quantityFor(Product product) {
    return _items[_keyFor(product)]?.quantity ?? 0;
  }

  void clearCart() {
    _items.clear();
  }

  int get totalCount =>
      _items.values.fold(0, (sum, item) => sum + item.quantity);

  double get totalPrice =>
      _items.values.fold(0, (sum, item) => sum + item.lineTotal);

  String _keyFor(Product product) {
    if (product.id.trim().isNotEmpty) {
      return product.id.trim();
    }
    return product.title.trim().toLowerCase();
  }
}
