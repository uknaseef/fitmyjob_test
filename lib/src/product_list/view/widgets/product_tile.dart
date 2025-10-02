import 'package:flutter/material.dart';

class ProductTile extends StatelessWidget {
  final VoidCallback? onTap;
  final String? productName;
  final String? description;
  final String? category;
  final double? price;

  const ProductTile({
    super.key,
    this.onTap,
    this.productName,
    this.description,
    this.category,
    this.price,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Card(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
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
