import 'package:circle_fashion/app.dart';
import 'package:circle_fashion/data/local_storage.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));

  Future<void> openApp(WidgetTester tester) async {
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 2.6;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(CircleApp(storage: await LocalStorage.open()));
    await tester.pump(const Duration(milliseconds: 300));
    await tester.pumpAndSettle();
    await tester.pump(const Duration(milliseconds: 600));
    await tester.pumpAndSettle();
  }

  testWidgets('add a product to the cart and place an order', (tester) async {
    await openApp(tester);
    expect(find.text('Shop sustainable. Donate what you no longer wear.'), findsOneWidget);

    await tester.tap(find.text('Trenchcoat'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Add to cart'));
    await tester.pump();
    expect(find.text('Please choose a size first'), findsOneWidget);

    await tester.tap(find.text('M'));
    await tester.tap(find.text('Add to cart'));
    await tester.pumpAndSettle();
    await tester.pageBack();
    await tester.pumpAndSettle();

    await tester.tap(find.text('Cart'));
    await tester.pumpAndSettle();
    expect(find.text('Size M  •  \$120.00'), findsOneWidget);

    await tester.tap(find.text('Place order'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Confirm'));
    await tester.pumpAndSettle();
    expect(find.text('Your cart is empty'), findsOneWidget);
  });

  testWidgets('the donation form checks the fields before saving', (tester) async {
    await openApp(tester);
    await tester.tap(find.text('Donate'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Submit donation'));
    await tester.pumpAndSettle();
    expect(find.text('Please enter your name'), findsOneWidget);
    expect(find.text('Please choose a clothing type'), findsOneWidget);
  });

  testWidgets('the app opens in arabic when the language is saved as arabic', (tester) async {
    SharedPreferences.setMockInitialValues({'language': 'ar'});
    await openApp(tester);
    expect(find.text('المتجر'), findsOneWidget);
    expect(find.text('معطف ترنش'), findsOneWidget);
    expect(Directionality.of(tester.element(find.text('المتجر'))), TextDirection.rtl);
  });

  testWidgets('donate banner opens the donate tab', (tester) async {
    await openApp(tester);
    await tester.tap(find.text('Donate now'));
    await tester.pumpAndSettle();
    expect(find.text('Submit donation'), findsOneWidget);
  });

  testWidgets('save a favorite and filter by favorites', (tester) async {
    await openApp(tester);
    await tester.tap(find.text('Favorites'));
    await tester.pumpAndSettle();
    expect(find.text('No favorites yet'), findsOneWidget);

    await tester.tap(find.text('All'));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Add to favorites').first);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Favorites'));
    await tester.pumpAndSettle();
    expect(find.text('Trenchcoat'), findsOneWidget);
    expect(find.text('Belted Skirt'), findsNothing);
  });
}
