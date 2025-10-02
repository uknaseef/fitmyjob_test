import 'package:flutter/material.dart';

class ProductDetailSheet extends StatelessWidget {
  final String? productName;
  final String? description;
  final String? category;
  final double? price;
  const ProductDetailSheet({
    super.key,
    this.productName,
    this.description,
    this.category,
    this.price,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0).copyWith(bottom: 40),
      child: SizedBox(
        width: double.infinity,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              title: Text(productName ?? 'Product Name'),
              subtitle: Text(description ?? 'Product Description'),
              trailing: Text('\$${price?.toStringAsFixed(2) ?? '0.00'}'),
            ),
            Padding(
              padding: const EdgeInsets.only(left: 16.0, bottom: 15.0),
              child: Text(category ?? 'Category: N/A'),
            ),
          ],
        ),
      ),
    );
  }
}
