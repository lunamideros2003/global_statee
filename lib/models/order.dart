import 'cart_item.dart';

enum OrderStatus { pending, preparing, delivered }

class Order {
  final String id;
  final List<CartItem> items;
  double total;
  OrderStatus status;
  final DateTime createdAt;
  Order({
    required this.id,
    required this.items,
    required this.total,
    required this.status,
    required this.createdAt,
  });
  Map<String, dynamic> toMap() => {
        'id': id,
        'items': items.map((e) => e.toMap()).toList(),
        'total': total,
        'status': status.name,
        'createdAt': createdAt.millisecondsSinceEpoch,
      };
  factory Order.fromMap(Map<String, dynamic> map) => Order(
        id: map['id'],
        items: (map['items'] as List)
            .map((e) => CartItem.fromMap(Map<String, dynamic>.from(e)))
            .toList(),
        total: (map['total'] as num).toDouble(),
        status: OrderStatus.values
            .firstWhere((s) => s.name == (map['status'] as String)),
        createdAt:
            DateTime.fromMillisecondsSinceEpoch(map['createdAt'] as int),
      );
}
