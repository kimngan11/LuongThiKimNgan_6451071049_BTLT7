import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/user.dart';

class UserService {
  Future<List<User>> fetchUsers() async {// Hàm để lấy danh sách user từ API
    final response = await http.get(
      Uri.parse('https://jsonplaceholder.typicode.com/users'),// Gọi API để lấy danh sách user
    );

    if (response.statusCode == 200) {// Nếu thành công, trả về danh sách User được tạo từ JSON
      final List<dynamic> jsonList = jsonDecode(response.body);// Giải mã JSON thành List<dynamic>
      return jsonList.map((json) => User.fromJson(json)).toList();// Chuyển List<dynamic> thành List<User> bằng cách map từng phần tử JSON sang User object
    } else {
      throw Exception('Lỗi khi tải danh sách user');
    }
  }
}
