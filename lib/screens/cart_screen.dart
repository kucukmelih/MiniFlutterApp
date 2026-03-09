import 'package:flutter/material.dart';

import '../models/product.dart';
import '../services/cart_service.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  final CartService _cart = CartService.instance;

  @override
  Widget build(BuildContext context) {
    final items = _cart.items;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Sepetim'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: items.isEmpty
            ? const Center(
                child: Text(
                  'Sepetiniz şu anda boş.',
                  style: TextStyle(fontSize: 16),
                ),
              )
            : Column(
                children: [
                  Expanded(
                    child: ListView.separated(
                      itemCount: items.length,
                      separatorBuilder: (_, __) => const SizedBox(height: 10),
                      itemBuilder: (context, index) {
                        final item = items[index];
                        return _buildCartItem(item);
                      },
                    ),
                  ),
                  const SizedBox(height: 8),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text('Toplam Ürün Adedi: ${_cart.totalCount}'),
                  ),
                  const SizedBox(height: 4),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      'Genel Toplam: ${_formattedTotal(items)}',
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton.icon(
                      onPressed: () {
                        setState(() {
                          _cart.clearCart();
                        });
                      },
                      icon: const Icon(Icons.delete_outline),
                      label: const Text('Sepeti Temizle'),
                    ),
                  ),
                ],
              ),
      ),
    );
  }

  Widget _buildCartItem(CartItem item) {
    final lineTotal = Product.formatAmount(
      item.lineTotal,
      item.product.currency,
    );

    return Card(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.all(10),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.product.title,
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Birim Fiyat: ${item.product.displayPrice}',
                    style: const TextStyle(fontSize: 12, color: Colors.black54),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Alt Toplam: $lineTotal',
                    style: const TextStyle(
                      color: Colors.teal,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            Column(
              children: [
                Row(
                  children: [
                    IconButton(
                      onPressed: () {
                        setState(() {
                          _cart.decreaseProduct(item.product);
                        });
                      },
                      icon: const Icon(Icons.remove_circle_outline),
                      tooltip: 'Azalt',
                    ),
                    Text(
                      '${item.quantity}',
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    IconButton(
                      onPressed: () {
                        setState(() {
                          _cart.addProduct(item.product);
                        });
                      },
                      icon: const Icon(Icons.add_circle_outline),
                      tooltip: 'Arttır',
                    ),
                  ],
                ),
                TextButton.icon(
                  onPressed: () {
                    setState(() {
                      _cart.removeProduct(item.product);
                    });
                  },
                  icon: const Icon(Icons.delete_outline),
                  label: const Text('Sil'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  String _formattedTotal(List<CartItem> items) {
    if (items.isEmpty) {
      return '0 TL';
    }

    final currencies =
        items.map((item) => item.product.currency.trim().toUpperCase()).toSet();

    if (currencies.length == 1) {
      return Product.formatAmount(_cart.totalPrice, currencies.first);
    }

    return '${_cart.totalPrice.toStringAsFixed(2)} (karışık para birimi)';
  }
}
