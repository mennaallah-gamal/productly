import 'dart:convert';
// ignore: depend_on_referenced_packages
import 'package:http/http.dart' as http;
import '../models/product_model.dart';

class ApiService {
  static const String _baseUrl = 'https://dummyjson.com';

  Future<List<ProductModel>> getProducts({String query = ''}) async {
    final uri = query.trim().isEmpty
        ? Uri.parse('$_baseUrl/products?limit=100')
        : Uri.parse('$_baseUrl/products/search')
        .replace(queryParameters: {'q': query.trim()});

    final response = await http.get(uri);

    if (response.statusCode != 200) {
      throw Exception('Failed to load products (${response.statusCode})');
    }

    final data = jsonDecode(response.body) as Map<String, dynamic>;
    final list = data['products'] as List<dynamic>;
    return list
        .map((e) => ProductModel.fromJson(e as Map<String, dynamic>))
        .toList();
  }
}
