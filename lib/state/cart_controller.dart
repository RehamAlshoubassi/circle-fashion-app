import 'package:flutter/foundation.dart';

import '../data/local_storage.dart';
import '../models/cart_item.dart';
import '../models/order.dart';
import '../models/product.dart';

//cart state
class CartController extends ChangeNotifier {
  CartController(this._storage) : _items = _storage.loadCart();

  final LocalStorage _storage;
  final List<CartItem> _items;
  String? _coupon;

  static const couponCode = 'CIRCLE10';
  static const couponRate = 0.10;

  List<CartItem> get items => List.unmodifiable(_items);
  bool get isEmpty => _items.isEmpty;
  int get count => _items.fold(0, (sum, item) => sum + item.quantity);
  double get subtotal => _items.fold(0, (sum, item) => sum + item.total);
  double get discount => _coupon == null ? 0 : subtotal * couponRate;
  double get total => subtotal - discount;
  String? get coupon => _coupon;

  //add or increase
  void add(Product product, String size, int quantity) {
    final index = _items.indexWhere(
      (item) => item.product.id == product.id && item.size == size,
    );
    if (index == -1) {
      _items.add(CartItem(product: product, size: size, quantity: quantity));
    } else {
      _items[index] = _items[index].copyWith(
        quantity: _items[index].quantity + quantity,
      );
    }
    _changed();
  }

  //change quantity, zero removes
  void setQuantity(CartItem item, int quantity) {
    final index = _items.indexWhere((line) => line.key == item.key);
    if (index == -1) return;
    if (quantity <= 0) {
      _items.removeAt(index);
    } else {
      _items[index] = _items[index].copyWith(quantity: quantity);
    }
    _changed();
  }

  void remove(CartItem item) => setQuantity(item, 0);

  //coupon
  bool applyCoupon(String code) {
    if (code.trim().toUpperCase() != couponCode) return false;
    _coupon = couponCode;
    notifyListeners();
    return true;
  }

  void clearCoupon() {
    _coupon = null;
    notifyListeners();
  }

  //turn the cart into an order
  Order checkout() {
    final order = Order(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      createdAt: DateTime.now(),
      itemCount: count,
      subtotal: subtotal,
      discount: discount,
      total: total,
    );
    _items.clear();
    _coupon = null;
    _changed();
    return order;
  }

  void _changed() {
    _storage.saveCart(_items);
    notifyListeners();
  }
}
