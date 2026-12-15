import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/cart_item.dart';
import '../models/donation.dart';
import '../models/order.dart';
import 'product_catalog.dart';

//saving on the phone
class LocalStorage {
  LocalStorage(this._prefs);

  final SharedPreferences _prefs;
  static const _cartKey = 'cart';
  static const _ordersKey = 'orders';
  static const _donationsKey = 'donations';
  static const _languageKey = 'language';
  static const _favoritesKey = 'favorites';

  static Future<LocalStorage> open() async =>
      LocalStorage(await SharedPreferences.getInstance());

  //cart
  List<CartItem> loadCart() {
    final items = <CartItem>[];
    for (final json in _readList(_cartKey)) {
      final product = findProduct(json['productId'] as String);
      if (product != null)
        items.add(
          CartItem(
            product: product,
            size: json['size'] as String,
            quantity: json['quantity'] as int,
          ),
        );
    }
    return items;
  }

  Future<void> saveCart(List<CartItem> items) =>
      _writeList(_cartKey, items.map((item) => item.toJson()).toList());

  //orders
  List<Order> loadOrders() =>
      _readList(_ordersKey).map(Order.fromJson).toList();
  Future<void> saveOrders(List<Order> orders) =>
      _writeList(_ordersKey, orders.map((order) => order.toJson()).toList());

  //donations
  List<Donation> loadDonations() =>
      _readList(_donationsKey).map(Donation.fromJson).toList();
  Future<void> saveDonations(List<Donation> donations) => _writeList(
    _donationsKey,
    donations.map((donation) => donation.toJson()).toList(),
  );

  //language, null means the phone language
  String? loadLanguage() => _prefs.getString(_languageKey);
  Future<void> saveLanguage(String? code) => code == null
      ? _prefs.remove(_languageKey)
      : _prefs.setString(_languageKey, code);

  //favorites
  List<String> loadFavorites() => _prefs.getStringList(_favoritesKey) ?? [];
  Future<void> saveFavorites(List<String> ids) =>
      _prefs.setStringList(_favoritesKey, ids);

  List<Map<String, dynamic>> _readList(String key) {
    final raw = _prefs.getString(key);
    if (raw == null) return [];
    return (jsonDecode(raw) as List).cast<Map<String, dynamic>>();
  }

  Future<void> _writeList(String key, List<Map<String, dynamic>> list) =>
      _prefs.setString(key, jsonEncode(list));
}
