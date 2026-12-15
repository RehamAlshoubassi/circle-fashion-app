import 'package:circle_fashion/data/local_storage.dart';
import 'package:circle_fashion/models/donation.dart';
import 'package:circle_fashion/models/order.dart';
import 'package:circle_fashion/state/activity_controller.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

Donation _donation(String id, int quantity) => Donation(id: id, donorName: 'Sara', phone: '0599000000', type: ClothingType.dresses, condition: ClothingCondition.gentlyUsed, quantity: quantity, notes: '', createdAt: DateTime(2026, 12, 13));

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));

  test('donations are saved and the newest comes first', () async {
    final activity = ActivityController(await LocalStorage.open());
    await activity.addDonation(_donation('1', 3));
    await activity.addDonation(_donation('2', 4));
    expect(activity.donatedPieces, 7);
    expect(activity.savedKg, closeTo(2.1, 0.001));
    expect(activity.donations.first.id, '2');

    final reopened = ActivityController(await LocalStorage.open());
    expect(reopened.donations.length, 2);
    expect(reopened.donations.last.condition, ClothingCondition.gentlyUsed);
  });

  test('orders are saved', () async {
    final activity = ActivityController(await LocalStorage.open());
    await activity.addOrder(Order(id: '10', createdAt: DateTime(2026, 12, 13), itemCount: 2, subtotal: 100, discount: 10, total: 90));
    final reopened = ActivityController(await LocalStorage.open());
    expect(reopened.orders.single.total, 90);
  });
}
