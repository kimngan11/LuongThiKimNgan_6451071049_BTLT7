import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/product.dart';

class ProductService {
  Map<String, String> get _headers => {
    'User-Agent':
        'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36',
    'Content-Type': 'application/json',
  };

  Future<Product> fetchProduct(int id) async {
    final response = await http.get(
      Uri.parse('https://fakestoreapi.com/products/$id'),
      headers: _headers,
    );

    if (response.statusCode == 200) {
      return Product.fromJson(jsonDecode(response.body));
    } else {
      throw Exception('Lỗi khi tải sản phẩm');
    }
  }
}
