import 'package:flutter/material.dart';
import '../view_model/product_view_model.dart';

class SearchScreen extends StatelessWidget {
  final ProductViewModel productViewModel;
  const SearchScreen({super.key, required this.productViewModel});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Search")),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: TextField(
              decoration: InputDecoration(
                hintText: "Search products...",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8.0),
                ),
                prefixIcon: Icon(Icons.search),
              ),
              onChanged: (value) {
                productViewModel.searchProduct(value);
              },
            ),
          ),
        ],
      ),
    );
  }
}
