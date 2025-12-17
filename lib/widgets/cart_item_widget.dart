import 'package:flutter/material.dart';
import '../models/product.dart';

class CartItemWidget extends StatelessWidget {
  final Product product;
  final VoidCallback onRemove;

  const CartItemWidget({super.key, required this.product, required this.onRemove});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Image.network(product.imageUrl, width: 50, fit: BoxFit.cover),
      title: Text(product.name),
      subtitle: Text('${product.price} บาท'),
      trailing: IconButton(
        icon: const Icon(Icons.delete),
        onPressed: onRemove,
      ),
    );
  }
}
