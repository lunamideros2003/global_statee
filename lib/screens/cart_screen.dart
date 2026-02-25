import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/cart_controller.dart';
import '../controllers/order_controller.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final cart = Get.find<CartController>();
    final orders = Get.find<OrderController>();
    return Column(
      children: [
        Expanded(
          child: Obx(() {
            if (cart.items.isEmpty) {
              return const Center(child: Text('Cart is empty'));
            }
            return ListView.separated(
              padding: const EdgeInsets.all(16),
              itemCount: cart.items.length,
              separatorBuilder: (_, i) => const SizedBox(height: 8),
              itemBuilder: (context, index) {
                final item = cart.items[index];
                return Card(
                  child: ListTile(
                    title: Text(item.product.name),
                    subtitle:
                        Text('\$${item.product.price.toStringAsFixed(2)} x ${item.quantity}'),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          onPressed: () => cart.decrement(item.product),
                          icon: const Icon(Icons.remove),
                        ),
                        Text('${item.quantity}'),
                        IconButton(
                          onPressed: () => cart.increment(item.product),
                          icon: const Icon(Icons.add),
                        ),
                      ],
                    ),
                  ),
                );
              },
            );
          }),
        ),
        Container(
          padding: const EdgeInsets.all(16),
          child: Obx(() {
            final total = cart.total;
            return Row(
              children: [
                Expanded(
                  child: Text(
                    'Total: \$${total.toStringAsFixed(2)}',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                ),
                FilledButton(
                  onPressed: cart.items.isEmpty
                      ? null
                      : () {
                          orders.placeOrder(cart.items);
                          cart.clear();
                          Get.snackbar('Order placed', 'Your order is now pending',
                              snackPosition: SnackPosition.BOTTOM);
                        },
                  child: const Text('Place Order'),
                ),
              ],
            );
          }),
        )
      ],
    );
  }
}
