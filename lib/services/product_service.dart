import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/product.dart';

class ProductService {
  ProductService({http.Client? client}) : _client = client ?? http.Client();
  final http.Client _client;
  static const _host = 'dummyjson.com';

  Future<Map<String, dynamic>> _get(String path) async {
    final response = await _client
        .get(Uri.https(_host, path))
        .timeout(const Duration(seconds: 20));
    if (response.statusCode != 200) {
      throw Exception('HTTP ${response.statusCode}');
    }
    return jsonDecode(response.body) as Map<String, dynamic>;
  }

  Future<List<Product>> getProducts() async {
    final data = await _get('/products');
    return (data['products'] as List<dynamic>)
        .map((item) => Product.fromJson(item as Map<String, dynamic>))
        .toList();
  }

  Future<Product> getProduct(int id) async =>
      Product.fromJson(await _get('/products/$id'));
  void dispose() => _client.close();
}
