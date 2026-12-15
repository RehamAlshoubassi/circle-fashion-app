import 'package:circle_fashion/data/local_storage.dart';
import 'package:circle_fashion/data/product_catalog.dart';
import 'package:circle_fashion/state/cart_controller.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  late LocalStorage storage;
  final coat = productCatalog.first;
  final skirt = productCatalog[1];

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    storage = await LocalStorage.open();
  });

  test('adding the same product and size increases the quantity', () {
    final cart = CartController(storage)
      ..add(coat, 'M', 1)
      ..add(coat, 'M', 2);
    expect(cart.items.length, 1);
    expect(cart.count, 3);
    expect(cart.subtotal, coat.price * 3);
  });

  test('a different size is a separate line', () {
    final cart = CartController(storage)
      ..add(coat, 'M', 1)
      ..add(coat, 'L', 1);
    expect(cart.items.length, 2);
  });

  test('quantity zero removes the line', () {
    final cart = CartController(storage)..add(skirt, 'S', 2);
    cart.setQuantity(cart.items.first, 0);
    expect(cart.isEmpty, isTrue);
  });

  test('only the right coupon gives 10% off', () {
    final cart = CartController(storage)..add(coat, 'M', 1);
    expect(cart.applyCoupon('WRONG'), isFalse);
    expect(cart.discount, 0);
    expect(cart.applyCoupon(' circle10 '), isTrue);
    expect(cart.total, closeTo(coat.price * 0.9, 0.001));
  });

  test('checkout returns the order and empties the cart', () {
    final cart = CartController(storage)
      ..add(coat, 'M', 1)
      ..add(skirt, 'S', 2);
    final order = cart.checkout();
    expect(order.itemCount, 3);
    expect(order.total, coat.price + skirt.price * 2);
    expect(cart.isEmpty, isTrue);
  });

  test('the cart is still there after reopening the app', () async {
    CartController(storage).add(skirt, 'XL', 2);
    final reopened = CartController(await LocalStorage.open());
    expect(reopened.items.single.product.id, skirt.id);
    expect(reopened.items.single.quantity, 2);
  });
}
