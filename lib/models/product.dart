class Product {
  final String id;
  final String name;
  final double price;
  final String? imageUrl;
  const Product({
    required this.id,
    required this.name,
    required this.price,
    this.imageUrl,
  });
  Map<String, dynamic> toMap() =>
      {'id': id, 'name': name, 'price': price, 'imageUrl': imageUrl};
  factory Product.fromMap(Map<String, dynamic> map) => Product(
        id: map['id'],
        name: map['name'],
        price: (map['price'] as num).toDouble(),
        imageUrl: map['imageUrl'],
      );
}
