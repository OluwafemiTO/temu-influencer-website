import 'package:flutter/material.dart';
import 'home_page.dart';
import 'shopping_page.dart';
import 'theme.dart';

void main() {
  runApp(const GatewayFindsApp());
}

class GatewayFindsApp extends StatelessWidget {
  const GatewayFindsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Gateway Finds — Curated Temu Deals',
      debugShowCheckedModeBanner: false,
      theme: buildAppTheme(),
      routes: {
        '/': (context) => const HomePage(),
        '/shop': (context) => const ShoppingPage(),
      },
      initialRoute: '/',
    );
  }
}