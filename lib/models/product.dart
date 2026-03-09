class Product {
  final String id;
  final String title;
  final String description;
  final double price;
  final String currency;
  final String category;
  final String image;

  const Product({
    required this.id,
    required this.title,
    required this.description,
    required this.price,
    required this.currency,
    required this.category,
    required this.image,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    final dynamic rawImage = json['image'] ??
        json['thumbnail'] ??
        json['image_url'] ??
        json['photo'];

    String resolvedImage = '';
    if (rawImage is String) {
      resolvedImage = rawImage;
    } else if (rawImage is List && rawImage.isNotEmpty) {
      resolvedImage = rawImage.first.toString();
    } else if (json['images'] is List && (json['images'] as List).isNotEmpty) {
      resolvedImage = (json['images'] as List).first.toString();
    }

    return Product(
      id: (json['id'] ?? json['product_id'] ?? '').toString(),
      title: (json['title'] ?? json['name'] ?? 'İsimsiz Ürün').toString(),
      description:
          (json['description'] ?? json['desc'] ?? 'Açıklama bulunmuyor.')
              .toString(),
      price: _parsePrice(json['price'] ?? json['amount'] ?? json['cost']),
      currency: _parseCurrency(json),
      category: (json['category'] ?? json['type'] ?? 'Genel').toString(),
      image: resolvedImage,
    );
  }

  String get displayPrice => formatAmount(price, currency);

  static String formatAmount(double amount, String currencyCode) {
    if (amount <= 0) {
      return 'Fiyat bilgisi yok';
    }

    final normalized = currencyCode.trim().toUpperCase();
    final amountText =
        amount % 1 == 0 ? amount.toStringAsFixed(0) : amount.toStringAsFixed(2);

    switch (normalized) {
      case 'USD':
        return '\$$amountText';
      case 'TRY':
      case 'TL':
        return '$amountText TL';
      case 'EUR':
        return '€$amountText';
      default:
        if (normalized.isEmpty) {
          return amountText;
        }
        return '$amountText $normalized';
    }
  }

  static String _parseCurrency(Map<String, dynamic> json) {
    final raw = (json['currency'] ?? json['currency_code'] ?? '').toString();
    if (raw.isEmpty) {
      return 'TL';
    }
    return raw;
  }

  static double _parsePrice(dynamic value) {
    if (value is num) {
      return value.toDouble();
    }
    if (value is String) {
      final cleaned = value.replaceAll(RegExp(r'[^0-9.,]'), '');

      if (cleaned.isEmpty) {
        return 0.0;
      }

      final hasDot = cleaned.contains('.');
      final hasComma = cleaned.contains(',');
      String normalized = cleaned;

      // "1.299,99" -> "1299.99", "1,299.99" -> "1299.99"
      if (hasDot && hasComma) {
        final lastComma = cleaned.lastIndexOf(',');
        final lastDot = cleaned.lastIndexOf('.');
        if (lastComma > lastDot) {
          normalized = cleaned.replaceAll('.', '').replaceAll(',', '.');
        } else {
          normalized = cleaned.replaceAll(',', '');
        }
      } else if (hasComma) {
        normalized = cleaned.replaceAll(',', '.');
      }

      return double.tryParse(normalized) ?? 0.0;
    }
    return 0.0;
  }
}
