import 'package:flutter/material.dart';
import 'pages/login_page.dart';

void main() {
  runApp(const RawnoteButcherApp());
}

class RawnoteButcherApp extends StatelessWidget {
  const RawnoteButcherApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Rawnote Butcher',
      theme: ThemeData(primarySwatch: Colors.red),
      home: const LoginPage(),
    );
  }
}
