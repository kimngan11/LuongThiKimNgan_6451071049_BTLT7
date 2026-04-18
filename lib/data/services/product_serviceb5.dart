import 'dart:convert';
import 'package:http/http.dart' as http;

class ProductService {
  // Dùng DummyJSON hỗ trợ search thật tốt hơn
  final String baseUrl = "https://dummyjson.com/products/search";

  Future search(String keyword) async {
    final uri = Uri.parse(baseUrl).replace(queryParameters: {'q': keyword});
    final res = await http.get(uri);
    if (res.statusCode == 200) {
      final data = jsonDecode(res.body);
      return data['products']; // DummyJSON bọc kết quả trong field 'products'
    } else {
      throw Exception('Lỗi: ${res.statusCode}');
    }
  }
}
