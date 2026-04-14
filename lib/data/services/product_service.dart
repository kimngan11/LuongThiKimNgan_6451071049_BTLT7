import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/product.dart';

class ProductService {
  Future<Product> fetchProduct(int id) async {// Hàm để lấy chi tiết sản phẩm theo ID
    final response = await http.get(
      Uri.parse('https://fakestoreapi.com/products/$id'),// Gọi API để lấy chi tiết sản phẩm
    );

    if (response.statusCode == 200) {
      return Product.fromJson(jsonDecode(response.body));// Nếu thành công, trả về instance Product được tạo từ JSON
    } else {
      throw Exception('Lỗi khi tải sản phẩm');
    }
  }
}
