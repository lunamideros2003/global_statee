import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import '../models/order.dart';
import '../models/cart_item.dart';

class OrderController extends GetxController {
  final orders = <Order>[].obs;
  final _box = GetStorage();

  @override
  void onInit() {
    final saved = _box.read<List>('orders');
    if (saved != null) {
      orders.assignAll(saved
          .map((e) => Order.fromMap(Map<String, dynamic>.from(e)))
          .toList());
    }
    ever(orders, (_) => _save());
    super.onInit();
  }

  Order placeOrder(List<CartItem> items) {
    final id = DateTime.now().microsecondsSinceEpoch.toString();
    final total =
        items.fold(0.0, (sum, e) => sum + e.product.price * e.quantity);
    final order = Order(
      id: id,
      items: items.map((e) => CartItem(product: e.product, quantity: e.quantity)).toList(),
      total: total,
      status: OrderStatus.pending,
      createdAt: DateTime.now(),
    );
    orders.insert(0, order);
    return order;
  }

  void updateStatus(String id, OrderStatus status) {
    final idx = orders.indexWhere((o) => o.id == id);
    if (idx >= 0) {
      orders[idx].status = status;
      orders.refresh();
    }
  }

  void _save() {
    _box.write('orders', orders.map((e) => e.toMap()).toList());
  }
}
