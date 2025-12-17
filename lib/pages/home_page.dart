import 'package:flutter/material.dart';
import '../models/product.dart';
import '../data/sample_products.dart';
import '../widgets/product_tile.dart';
import 'cart_page.dart';
import 'about_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<Product> cart = [];
  int selectedIndex = 0;

  void addToCart(Product product) {
    setState(() {
      cart.add(product);
    });
  }

  List<Widget> get pages => [
        ListView.builder(
          itemCount: sampleProducts.length,
          itemBuilder: (context, index) {
            final product = sampleProducts[index];
            return ProductTile(product: product, onTap: () => addToCart(product));
          },
        ),
        CartPage(cartItems: cart),
        const AboutPage(),
      ];

  void onTapBottomNav(int index) {
    setState(() {
      selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Rawnote Butcher'),
        backgroundColor: Colors.brown,
      ),
      body: pages[selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: selectedIndex,
        selectedItemColor: Colors.brown,
        onTap: onTapBottomNav,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.store), label: 'สินค้า'),
          BottomNavigationBarItem(icon: Icon(Icons.shopping_cart), label: 'ตะกร้า'),
          BottomNavigationBarItem(icon: Icon(Icons.info), label: 'เกี่ยวกับเรา'),
        ],
      ),
    );
  }
}
