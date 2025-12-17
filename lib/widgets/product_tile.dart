import 'package:flutter/material.dart';
import '../models/product.dart';

class ProductTile extends StatelessWidget {
  final Product product;
  final VoidCallback onTap;

  const ProductTile({super.key, required this.product, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.all(10),
      child: ListTile(
        leading: Image.network(product.imageUrl, width: 60, height: 60, fit: BoxFit.cover),
        title: Text(product.name),
        subtitle: Text('${product.price} บาท / กก.'),
        trailing: IconButton(
          icon: const Icon(Icons.add_shopping_cart),
          onPressed: onTap,
        ),
      ),
    );
  }
}
