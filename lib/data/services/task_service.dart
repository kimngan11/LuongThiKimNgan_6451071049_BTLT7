import 'dart:convert';
import 'package:http/http.dart' as http;

class TaskService {
  final String baseUrl = "https://jsonplaceholder.typicode.com/todos";

  Map<String, String> get _headers => {
    'User-Agent':
        'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36',
    'Content-Type': 'application/json',
  };

  Future deleteTask(int id) async {
    final res = await http.delete(Uri.parse("$baseUrl/$id"), headers: _headers);
    if (res.statusCode == 200) {
      return res.body;
    } else {
      throw Exception('Lỗi: ${res.statusCode}');
    }
  }

  Future getTasks() async {
    final res = await http.get(Uri.parse(baseUrl), headers: _headers);
    if (res.statusCode == 200) {
      return jsonDecode(res.body);
    } else {
      throw Exception('Lỗi: ${res.statusCode}');
    }
  }
}
