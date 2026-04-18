import 'package:flutter/material.dart';
import '../data/services/news_service.dart';

class NewsScreen extends StatefulWidget {
  const NewsScreen({super.key});

  @override
  State<NewsScreen> createState() => _NewsScreenState();
}

class _NewsScreenState extends State<NewsScreen> {
  final NewsService service = NewsService();

  List news = [];

  @override
  void initState() {
    super.initState();
    loadNews();
  }

  Future<void> loadNews() async {
    try {
      final data = await service.getNews();
      if (mounted) {
        setState(() {
          news = data;
        });
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text("Error loading news: $e")));
      }
    }
  }

  Future<void> refresh() async {
    await loadNews();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("News")),
      body: RefreshIndicator(
        onRefresh: refresh,
        child: ListView.builder(
          itemCount: news.length,
          itemBuilder: (context, index) {
            return ListTile(title: Text(news[index]['title']));
          },
        ),
      ),
    );
  }
}
