import 'package:flutter/material.dart';
import '../data/models/user.dart';
import '../data/services/user_service.dart';

class UserListScreen extends StatelessWidget {
  final UserService _userService = UserService();// Tạo instance của UserService để gọi API

  UserListScreen({super.key});// Constructor mặc định

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Danh bạ')),

      // FutureBuilder tự động xử lý loading / error / data
      body: FutureBuilder<List<User>>(
        future: _userService.fetchUsers(),// Gọi API để lấy danh sách user
        builder: (context, snapshot) {
          // Đang tải
          if (snapshot.connectionState == ConnectionState.waiting) {// Nếu đang chờ dữ liệu trả về, hiển thị loading indicator
            return const Center(child: CircularProgressIndicator());// Hiển thị loading indicator khi đang chờ dữ liệu
          }

          // Có lỗi
          if (snapshot.hasError) {// Nếu có lỗi xảy ra, hiển thị thông báo lỗi
            return Center(child: Text('Lỗi: ${snapshot.error}'));// Hiển thị thông báo lỗi nếu có lỗi xảy ra
          }

          // Có dữ liệu
          final users = snapshot.data!;// Nếu có dữ liệu, hiển thị danh sách user
          return ListView.builder(
            itemCount: users.length,// Số lượng item trong danh sách bằng số lượng user
            itemBuilder: (context, index) {// Xây dựng từng item trong danh sách
              final user = users[index];// Lấy user tại vị trí index
              return ListTile(
                leading: CircleAvatar(child: Text('${user.id}')),
                title: Text(user.name),
                subtitle: Text(user.email),
              );
            },
          );
        },
      ),
    );
  }
}
