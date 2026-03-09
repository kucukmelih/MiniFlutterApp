import 'package:flutter/material.dart';

import '../models/product.dart';
import '../services/cart_service.dart';
import 'cart_screen.dart';

class ProductDetailScreen extends StatefulWidget {
  final Product product;

  const ProductDetailScreen({
    super.key,
    required this.product,
  });

  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen> {
  final CartService _cart = CartService.instance;

  int get _quantityInCart => _cart.quantityFor(widget.product);

  void _addOne({bool showMessage = false}) {
    setState(() {
      _cart.addProduct(widget.product);
    });

    if (showMessage) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Ürün sepete eklendi')),
      );
    }
  }

  void _removeOne() {
    setState(() {
      _cart.decreaseProduct(widget.product);
    });
  }

  @override
  Widget build(BuildContext context) {
    final quantity = _quantityInCart;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Ürün Detayı'),
        actions: [
          IconButton(
            onPressed: () async {
              await Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const CartScreen()),
              );
              if (!mounted) return;
              setState(() {});
            },
            icon: const Icon(Icons.shopping_cart_outlined),
            tooltip: 'Sepetim',
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(14),
              child: AspectRatio(
                aspectRatio: 1.2,
                child: widget.product.image.isNotEmpty
                    ? Image.network(
                        widget.product.image,
                        fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) => _imageFallback(),
                      )
                    : _imageFallback(),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              widget.product.title,
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(
              widget.product.displayPrice,
              style: const TextStyle(
                fontSize: 20,
                color: Colors.teal,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Kategori: ${widget.product.category}',
              style: const TextStyle(color: Colors.black54),
            ),
            const SizedBox(height: 12),
            Text(
              widget.product.description,
              style: const TextStyle(fontSize: 15),
            ),
            const SizedBox(height: 20),
            _buildCartAction(quantity),
          ],
        ),
      ),
    );
  }

  Widget _buildCartAction(int quantity) {
    if (quantity == 0) {
      return SizedBox(
        width: double.infinity,
        child: ElevatedButton.icon(
          onPressed: () => _addOne(showMessage: true),
          icon: const Icon(Icons.add_shopping_cart),
          label: const Text('Sepete Ekle'),
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Sepette: $quantity adet'),
        const SizedBox(height: 8),
        Row(
          children: [
            IconButton.filledTonal(
              onPressed: _removeOne,
              icon: const Icon(Icons.remove),
            ),
            const SizedBox(width: 12),
            Text(
              '$quantity',
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
            ),
            const SizedBox(width: 12),
            IconButton.filled(
              onPressed: _addOne,
              icon: const Icon(Icons.add),
            ),
          ],
        ),
      ],
    );
  }

  Widget _imageFallback() {
    return Container(
      color: Colors.grey.shade100,
      alignment: Alignment.center,
      child:
          const Icon(Icons.image_not_supported, size: 40, color: Colors.grey),
    );
  }
}
