import 'dart:convert';
import 'dart:io';

import '../models/product.dart';

class ProductService {
  static const String primaryApi = 'https://wantapi.com/products.php';
  static const String fallbackApi1 = 'https://fakestoreapi.com/products';
  static const String fallbackApi2 = 'https://dummyjson.com/products';

  Future<List<Product>> fetchProducts() async {
    const sources = [primaryApi, fallbackApi1, fallbackApi2];
    Exception? lastError;

    for (final source in sources) {
      try {
        final products = await _fetchFromSource(source);
        if (products.isNotEmpty) {
          return products;
        }
      } catch (e) {
        lastError = Exception('Kaynak hatası ($source): $e');
      }
    }

    throw lastError ?? Exception('Ürün verisi alınamadı.');
  }

  Future<List<Product>> _fetchFromSource(String url) async {
    final client = HttpClient();
    client.connectionTimeout = const Duration(seconds: 10);

    try {
      final request = await client.getUrl(Uri.parse(url));
      final response = await request.close();

      if (response.statusCode != 200) {
        throw HttpException('HTTP ${response.statusCode}');
      }

      final body = await response.transform(utf8.decoder).join();
      final decoded = jsonDecode(body);
      return _parseProducts(decoded);
    } finally {
      client.close(force: true);
    }
  }

  List<Product> _parseProducts(dynamic decoded) {
    List<dynamic> rawList = [];

    if (decoded is List) {
      rawList = decoded;
    } else if (decoded is Map<String, dynamic>) {
      if (decoded['products'] is List) {
        rawList = decoded['products'] as List<dynamic>;
      } else if (decoded['data'] is List) {
        rawList = decoded['data'] as List<dynamic>;
      } else if (decoded['items'] is List) {
        rawList = decoded['items'] as List<dynamic>;
      } else {
        throw const FormatException('Beklenmeyen JSON yapısı');
      }
    } else {
      throw const FormatException('Geçersiz yanıt formatı');
    }

    return rawList
        .whereType<Map>()
        .map((item) => Product.fromJson(Map<String, dynamic>.from(item)))
        .toList();
  }
}
