import 'product.dart';

//cart line
class CartItem {
  const CartItem({
    required this.product,
    required this.size,
    required this.quantity,
  });

  final Product product;
  final String size;
  final int quantity;

  double get total => product.price * quantity;
  String get key => '${product.id}_$size';

  CartItem copyWith({int? quantity}) => CartItem(
    product: product,
    size: size,
    quantity: quantity ?? this.quantity,
  );

  Map<String, dynamic> toJson() => {
    'productId': product.id,
    'size': size,
    'quantity': quantity,
  };
}
