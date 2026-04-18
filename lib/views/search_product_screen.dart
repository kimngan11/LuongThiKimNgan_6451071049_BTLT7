import 'package:flutter/material.dart';
import '../data/services/product_serviceb5.dart';

class SearchProductScreen extends StatefulWidget {
  const SearchProductScreen({super.key});

  @override
  State<SearchProductScreen> createState() => _SearchProductScreenState();
}

class _SearchProductScreenState extends State<SearchProductScreen> {
  final ProductService service = ProductService();
  final TextEditingController controller = TextEditingController();

  List products = [];
  bool loading = false;

  void search() async {
    if (controller.text.isEmpty) return;

    setState(() => loading = true);

    try {
      final data = await service.search(controller.text);

      setState(() {
        products = data;
        loading = false;
      });
    } catch (e) {
      setState(() => loading = false);
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text("Search error: $e")));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Search Product")),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              controller: controller,
              decoration: InputDecoration(
                labelText: "Keyword",
                suffixIcon: IconButton(
                  icon: const Icon(Icons.search),
                  onPressed: search,
                ),
              ),
              onSubmitted: (_) => search(),
            ),
          ),
          if (loading) const LinearProgressIndicator(),
          Expanded(
            child:
                products.isEmpty && !loading
                    ? const Center(child: Text("No products found"))
                    : ListView.builder(
                      itemCount: products.length,
                      itemBuilder: (context, index) {
                        final product = products[index];
                        return ListTile(
                          leading: Image.network(
                            product['thumbnail'],
                            width: 50,
                            errorBuilder: (_, __, ___) => const Icon(Icons.image),
                          ),
                          title: Text(product['title'] ?? 'No title'),
                          subtitle: Text("\$${product['price']}"),
                        );
                      },
                    ),
          ),
        ],
      ),
    );
  }
}
