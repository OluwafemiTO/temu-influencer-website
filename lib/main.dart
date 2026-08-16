import 'package:flutter/material.dart';
import 'home_page.dart';
import 'shopping_page.dart';

void main() {
  runApp(const GatewayFindsApp());
}

class GatewayFindsApp extends StatelessWidget {
  const GatewayFindsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Gateway Finds',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        fontFamily: 'Inter',
        colorSchemeSeed: const Color(0xFF6C63FF),
        scaffoldBackgroundColor: const Color(0xFFF8F8FC),
        useMaterial3: true,
      ),
      routes: {
        '/': (context) => const HomePage(),
        '/shop': (context) => const ShoppingPage(),
      },
      initialRoute: '/',
    );
  }
}