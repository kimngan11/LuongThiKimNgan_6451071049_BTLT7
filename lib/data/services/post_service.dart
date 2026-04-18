import 'dart:convert';
import 'package:http/http.dart' as http;

class PostService {
  final String baseUrl = "https://jsonplaceholder.typicode.com/posts";

  Map<String, String> get _headers => {
    'User-Agent':
        'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36',
    'Content-Type': 'application/json',
  };

  Future<dynamic> createPost(String content) async {
    final response = await http.post(
      Uri.parse(baseUrl),
      headers: _headers,
      body: jsonEncode({"title": content, "body": content, "userId": 1}),
    );

    if (response.statusCode == 201) {
      return jsonDecode(response.body);
    } else {
      throw Exception('Lỗi: ${response.statusCode}');
    }
  }
}
