import 'package:btlt7/views/product_detail_screen.dart';
import 'package:btlt7/views/user_list_screen.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(title: 'Demo Navigator', home: const HomeScreen());
  }
}

// Màn hình chính
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Home')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              child: const Text('Đi tới User List Bài 1'),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => UserListScreen()),
                );
              },
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              child: const Text('Đi tới Product Detail Bài 2'),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const ProductDetailScreen(productId: 1),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
