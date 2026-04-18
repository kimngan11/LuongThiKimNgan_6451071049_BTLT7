import 'package:btlt7/views/product_detail_screen.dart';
import 'package:btlt7/views/user_list_screen.dart';

import 'package:btlt7/views/create_post_screen.dart';
import 'package:btlt7/views/update_user_screen.dart';
import 'package:btlt7/views/task_list_screen.dart';
import 'package:btlt7/views/search_product_screen.dart';
import 'package:btlt7/views/news_screen.dart';

import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Demo Navigator Bài 1-7',
      debugShowCheckedModeBanner: false,
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  Widget buildButton(BuildContext context, String text, Widget screen) {
    return SizedBox(
      width: 250,
      child: ElevatedButton(
        child: Text(text),
        onPressed: () {
          Navigator.push(context, MaterialPageRoute(builder: (_) => screen));
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('HOME - BÀI 1 - 7')),

      body: Center(
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              buildButton(
                context,
                'Bài 1 - User List (GET API)',
                UserListScreen(),
              ),

              const SizedBox(height: 12),

              buildButton(
                context,
                'Bài 2 - Product Detail',
                const ProductDetailScreen(productId: 1),
              ),

              const SizedBox(height: 12),

              buildButton(
                context,
                'Bài 3 - Create Post (POST)',
                const CreatePostScreen(),
              ),

              const SizedBox(height: 12),

              buildButton(
                context,
                'Bài 4 - Update User (PUT)',
                const UpdateUserScreen(),
              ),

              const SizedBox(height: 12),

              buildButton(
                context,
                'Bài 5 - Delete Task (DELETE)',
                const TaskListScreen(),
              ),

              const SizedBox(height: 12),

              buildButton(
                context,
                'Bài 6 - Search Product',
                const SearchProductScreen(),
              ),

              const SizedBox(height: 12),

              buildButton(context, 'Bài 7 - News Refresh', const NewsScreen()),
            ],
          ),
        ),
      ),
    );
  }
}
