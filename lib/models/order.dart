//placed order
class Order {
  const Order({
    required this.id,
    required this.createdAt,
    required this.itemCount,
    required this.subtotal,
    required this.discount,
    required this.total,
  });

  final String id;
  final DateTime createdAt;
  final int itemCount;
  final double subtotal;
  final double discount;
  final double total;

  Map<String, dynamic> toJson() => {
    'id': id,
    'createdAt': createdAt.toIso8601String(),
    'itemCount': itemCount,
    'subtotal': subtotal,
    'discount': discount,
    'total': total,
  };

  factory Order.fromJson(Map<String, dynamic> json) => Order(
    id: json['id'] as String,
    createdAt: DateTime.parse(json['createdAt'] as String),
    itemCount: json['itemCount'] as int,
    subtotal: (json['subtotal'] as num).toDouble(),
    discount: (json['discount'] as num).toDouble(),
    total: (json['total'] as num).toDouble(),
  );
}
