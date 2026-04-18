import 'dart:convert';
import 'package:http/http.dart' as http;

class NewsService {
  final String baseUrl = "https://jsonplaceholder.typicode.com/posts";

  Map<String, String> get _headers => {
    'User-Agent':
        'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36',
    'Content-Type': 'application/json',
  };

  Future getNews() async {
    final res = await http.get(Uri.parse(baseUrl), headers: _headers);
    if (res.statusCode == 200) {
      return jsonDecode(res.body);
    } else {
      throw Exception('Lỗi: ${res.statusCode}');
    }
  }
}
