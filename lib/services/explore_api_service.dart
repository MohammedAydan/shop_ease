import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:shop_ease/models/product.dart';

class ExploreApiService {
  static const String _baseUrl = 'https://dummyjson.com/products';

  static Future<List<Product>> searchProducts(String query) async {
    final encodedQuery = Uri.encodeQueryComponent(query);
    final response = await http.get(
      Uri.parse('$_baseUrl/search?q=$encodedQuery'),
    );
    if (response.statusCode == 200) {
      final Map<String, dynamic> data =
          jsonDecode(response.body) as Map<String, dynamic>;
      final List<dynamic> items = data['products'] as List<dynamic>;
      return items
          .map((item) => Product.fromJson(item as Map<String, dynamic>))
          .toList();
    }
    throw Exception(
      'Failed to search products (status: ${response.statusCode})',
    );
  }

  static Future<List<String>> getCategories() async {
    final response = await http.get(Uri.parse('$_baseUrl/category-list'));
    if (response.statusCode == 200) {
      final List<dynamic> items = jsonDecode(response.body) as List<dynamic>;
      return items.map((item) => item.toString()).toList();
    }
    throw Exception(
      'Failed to load categories (status: ${response.statusCode})',
    );
  }

  static Future<List<Product>> getProductsByCategory(String category) async {
    final encodedCategory = Uri.encodeComponent(category);
    final response = await http.get(
      Uri.parse('$_baseUrl/category/$encodedCategory'),
    );
    if (response.statusCode == 200) {
      final Map<String, dynamic> data =
          jsonDecode(response.body) as Map<String, dynamic>;
      final List<dynamic> items = data['products'] as List<dynamic>;
      return items
          .map((item) => Product.fromJson(item as Map<String, dynamic>))
          .toList();
    }
    throw Exception(
      'Failed to load category products (status: ${response.statusCode})',
    );
  }
}
