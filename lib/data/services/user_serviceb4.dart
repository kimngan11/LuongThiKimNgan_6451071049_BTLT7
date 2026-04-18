import 'dart:convert';
import 'package:http/http.dart' as http;

class UserService {
  // Dùng JSONPlaceholder API thật
  final String baseUrl = "https://jsonplaceholder.typicode.com/users";

  Future getUser() async {
    final res = await http.get(Uri.parse("$baseUrl/1"));
    if (res.statusCode == 200) {
      return jsonDecode(res.body);
    } else {
      throw Exception('Lỗi: ${res.statusCode}');
    }
  }

  Future updateUser(Map data) async {
    final res = await http.put(
      Uri.parse("$baseUrl/1"),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode(data),
    );

    if (res.statusCode == 200) {
      return jsonDecode(res.body);
    } else {
      throw Exception('Lỗi: ${res.statusCode}');
    }
  }
}
