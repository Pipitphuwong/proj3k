import 'package:flutter/material.dart';
import '../models/product.dart';
import '../widgets/cart_item_widget.dart';
import 'checkout_page.dart';


class CartPage extends StatefulWidget {
  final List<Product> cartItems;

  const CartPage({super.key, required this.cartItems});

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  int get totalPrice => widget.cartItems.fold(0, (sum, item) => sum + item.price);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: widget.cartItems.isEmpty
              ? const Center(child: Text('ตะกร้าว่าง'))
              : ListView.builder(
                  itemCount: widget.cartItems.length,
                  itemBuilder: (context, index) {
                    final product = widget.cartItems[index];
                    return CartItemWidget(
                      product: product,
                      onRemove: () {
                        setState(() {
                          widget.cartItems.removeAt(index);
                        });
                      },
                    );
                  },
                ),
        ),
        const Divider(),
        Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('รวมทั้งหมด: $totalPrice บาท',
                  style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              ElevatedButton(
                onPressed: widget.cartItems.isEmpty
                    ? null
                    : () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => CheckoutPage(cartItems: widget.cartItems)),
                        ).then((_) {
                          setState(() {}); // รีเฟรชหลัง Checkout
                        });
                      },
                style: ElevatedButton.styleFrom(backgroundColor: Colors.brown),
                child: const Text('Checkout'),
              ),
            ],
          ),
        )
      ],
    );
  }
}
