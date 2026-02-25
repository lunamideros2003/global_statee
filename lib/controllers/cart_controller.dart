import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import '../models/cart_item.dart';
import '../models/product.dart';

class CartController extends GetxController {
  final items = <CartItem>[].obs;
  final _box = GetStorage();
  double get total =>
      items.fold(0, (sum, item) => sum + item.product.price * item.quantity);

  @override
  void onInit() {
    final saved = _box.read<List>('cart');
    if (saved != null) {
      items.assignAll(saved
          .map((e) => CartItem.fromMap(Map<String, dynamic>.from(e)))
          .toList());
    }
    ever(items, (_) => _save());
    super.onInit();
  }

  void add(Product product) {
    final idx = items.indexWhere((e) => e.product.id == product.id);
    if (idx >= 0) {
      items[idx].quantity += 1;
      items.refresh();
    } else {
      items.add(CartItem(product: product, quantity: 1));
    }
  }

  void increment(Product product) {
    final idx = items.indexWhere((e) => e.product.id == product.id);
    if (idx >= 0) {
      items[idx].quantity += 1;
      items.refresh();
    }
  }

  void decrement(Product product) {
    final idx = items.indexWhere((e) => e.product.id == product.id);
    if (idx >= 0) {
      final q = items[idx].quantity - 1;
      if (q <= 0) {
        items.removeAt(idx);
      } else {
        items[idx].quantity = q;
        items.refresh();
      }
    }
  }

  void remove(Product product) {
    items.removeWhere((e) => e.product.id == product.id);
  }

  void clear() {
    items.clear();
  }

  void _save() {
    _box.write('cart', items.map((e) => e.toMap()).toList());
  }
}
