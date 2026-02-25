import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/order_controller.dart';
import '../models/order.dart';

class OrdersScreen extends StatelessWidget {
  const OrdersScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final controller = Get.find<OrderController>();
    return Obx(() {
      if (controller.orders.isEmpty) {
        return const Center(child: Text('No orders yet'));
      }
      return ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: controller.orders.length,
        itemBuilder: (context, index) {
          final o = controller.orders[index];
          return Card(
            child: ListTile(
              title: Text('Order #${o.id.substring(o.id.length - 4)}'),
              subtitle: Text(
                  '${o.items.length} items • \$${o.total.toStringAsFixed(2)}'),
              trailing: DropdownButton<OrderStatus>(
                value: o.status,
                onChanged: (val) {
                  if (val != null) {
                    controller.updateStatus(o.id, val);
                  }
                },
                items: OrderStatus.values
                    .map((s) => DropdownMenuItem(
                          value: s,
                          child: Text(_label(s)),
                        ))
                    .toList(),
              ),
            ),
          );
        },
      );
    });
  }

  String _label(OrderStatus s) {
    switch (s) {
      case OrderStatus.pending:
        return 'Pending';
      case OrderStatus.preparing:
        return 'Preparing';
      case OrderStatus.delivered:
        return 'Delivered';
    }
  }
}
