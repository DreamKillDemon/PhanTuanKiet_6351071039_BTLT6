import 'package:flutter/material.dart';
import '../models/product.dart';
import '../widgets/product_card.dart';
import 'detail_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  final List<Product> products = const [
    Product(name: 'Laptop', price: 999, description: 'made by 6351071039'),
    Product(name: 'Phone', price: 699),
    Product(name: 'Headphones', price: 199),
    Product(name: 'Keyboard', price: 99),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Products')),
      body: ListView.builder(
        itemCount: products.length,
        itemBuilder: (context, index) {
          final p = products[index];

          return ProductCard(
            product: p,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => DetailScreen(product: p),
                ),
              );
            },
          );
        },
      ),
    );
  }
}