import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/cart_controller.dart';
import '../models/product.dart';

class ProductsScreen extends StatelessWidget {
  const ProductsScreen({super.key});

  List<Product> get _products => const [
        Product(id: 'p1', name: 'Margherita Pizza', price: 8.5),
        Product(id: 'p2', name: 'Pepperoni Pizza', price: 9.5),
        Product(id: 'p3', name: 'Veggie Burger', price: 7.0),
        Product(id: 'p4', name: 'Chicken Wrap', price: 6.5),
        Product(id: 'p5', name: 'Caesar Salad', price: 5.5),
        Product(id: 'p6', name: 'Iced Tea', price: 2.5),
      ];

  @override
  Widget build(BuildContext context) {
    final cart = Get.find<CartController>();
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: _products.length,
      itemBuilder: (context, index) {
        final p = _products[index];
        return Card(
          child: ListTile(
            title: Text(p.name),
            subtitle: Text('\$${p.price.toStringAsFixed(2)}'),
            trailing: FilledButton(
              onPressed: () {
                cart.add(p);
                Get.snackbar('Added', '${p.name} added to cart',
                    snackPosition: SnackPosition.BOTTOM, duration: const Duration(milliseconds: 800));
              },
              child: const Text('Add'),
            ),
          ),
        );
      },
    );
  }
}
