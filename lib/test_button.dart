import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  void pay(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('จ่ายเงินแล้ว')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: const Text('Test ElevatedButton')),
        body: Center(
          child: ElevatedButton(
            onPressed: () => pay(context),
            style: ElevatedButton.styleFrom(backgroundColor: Colors.brown),
            child: const Text('จ่ายเงิน'),
          ),
        ),
      ),
    );
  }
}
