// services/product_api_service.dart
import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:shop_ease/models/product.dart';

class ProductApiService {
  static Future<List<Product>> getAllProducts() async {
    final response = await http.get(
      Uri.parse('https://dummyjson.com/products'),
    );

    if (response.statusCode != 200) {
      throw Exception('Failed to load products');
    }

    final data = jsonDecode(response.body) as Map<String, dynamic>;
    final list = data['products'] as List;
    print('Fetched ${list.length} products from API');

    return list.map((item) => Product.fromJson(item)).toList();
  }
}
