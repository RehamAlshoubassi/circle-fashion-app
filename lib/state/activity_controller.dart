import 'package:flutter/foundation.dart';

import '../data/local_storage.dart';
import '../models/donation.dart';
import '../models/order.dart';

//orders and donations history
class ActivityController extends ChangeNotifier {
  ActivityController(this._storage)
    : _orders = _storage.loadOrders(),
      _donations = _storage.loadDonations();

  final LocalStorage _storage;
  final List<Order> _orders;
  final List<Donation> _donations;

  List<Order> get orders => List.unmodifiable(_orders.reversed);
  List<Donation> get donations => List.unmodifiable(_donations.reversed);
  int get donatedPieces =>
      _donations.fold(0, (sum, donation) => sum + donation.quantity);
  double get savedKg => donatedPieces * kgPerPiece;

  //average weight of one clothing piece
  static const kgPerPiece = 0.3;

  Future<void> addOrder(Order order) async {
    _orders.add(order);
    notifyListeners();
    await _storage.saveOrders(_orders);
  }

  Future<void> addDonation(Donation donation) async {
    _donations.add(donation);
    notifyListeners();
    await _storage.saveDonations(_donations);
  }
}
