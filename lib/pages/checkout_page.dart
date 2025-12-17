import 'package:flutter/material.dart';
import '../models/product.dart';

class CheckoutPage extends StatelessWidget {
  final List<Product> cartItems;

  const CheckoutPage({super.key, required this.cartItems});

  // คำนวณราคารวม
  int get totalPrice => cartItems.fold(0, (sum, item) => sum + item.price);

  void pay(BuildContext context) {
    final int paidAmount = totalPrice; // เก็บราคาก่อนล้างตะกร้า
    cartItems.clear(); // ล้างตะกร้า

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('ชำระเงินสำเร็จ'),
        content: Text('คุณได้ชำระเงินจำนวน $paidAmount บาท'),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.popUntil(context, (route) => route.isFirst);
            },
            child: const Text('ตกลง'),
          )
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Checkout'), backgroundColor: Colors.brown),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Expanded(
              child: cartItems.isEmpty
                  ? const Center(child: Text('ตะกร้าว่าง'))
                  : ListView.builder(
                      itemCount: cartItems.length,
                      itemBuilder: (context, index) {
                        final product = cartItems[index];
                        return ListTile(
                          title: Text(product.name),
                          trailing: Text('${product.price} บาท'),
                        );
                      },
                    ),
            ),
            const Divider(),
            Text(
              'รวมทั้งหมด: $totalPrice บาท',
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: cartItems.isEmpty ? null : () => pay(context),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.brown,
                padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 15),
              ),
              child: const Text(
                'จ่ายเงิน',
                style: TextStyle(fontSize: 16),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
