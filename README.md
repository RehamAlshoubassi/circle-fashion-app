# Circle Fashion App

A Flutter mobile app for sustainable fashion: shop clothing and donate the clothes you no longer wear, in one place. Available in English and Arabic.

This app is the mobile version of [Circle Fashion](https://github.com/RehamAlshoubassi/circle-fashion), my graduation project website ([live demo](https://rehamalshoubassi.github.io/circle-fashion/)).

## Screenshots

| Shop | Product | Shop (Arabic) | Activity (Arabic) |
| --- | --- | --- | --- |
| <img src="docs/screenshots/en_shop.png" width="200"> | <img src="docs/screenshots/en_product.png" width="200"> | <img src="docs/screenshots/ar_shop.png" width="200"> | <img src="docs/screenshots/ar_activity.png" width="200"> |

## Features

- Animated splash screen
- English and Arabic with full right-to-left layout. Follows the phone language, or pick one in the app
- Product catalog with category filters and a donate banner
- Favorites saved on the device
- Product details with image gallery, size selection, and quantity
- Shopping cart with quantity controls, coupon code, and order summary
- Order placement with order history
- Clothing donation form with validation (type, condition, number of pieces, notes)
- Activity screen with orders, donations, and an estimate of clothes kept out of landfills
- Cart, orders, donations, favorites, and language are kept after closing the app

## Tech stack

- Flutter and Dart, Material 3
- Localization with `flutter_localizations` and ARB files (`gen-l10n`)
- `shared_preferences` for local storage
- State with `ChangeNotifier` shared through an `InheritedWidget` (no external state package)
- Unit and widget tests with `flutter_test`
- GitHub Actions for analyze and test on every push

## Project structure

```
lib/
├── main.dart                 # Entry point, opens local storage
├── app.dart                  # MaterialApp, language, and app-wide controllers
├── core/
│   ├── l10n/                 # English and Arabic ARB files
│   ├── theme/                # Colors, fonts, and theme
│   └── utils/                # Price formatting
├── data/
│   ├── product_catalog.dart  # Store products
│   └── local_storage.dart    # Saving cart, orders, donations, favorites, language
├── models/                   # Product, CartItem, Order, Donation
├── state/                    # Cart, activity, favorites, and language controllers
├── screens/                  # Splash, Shop, Product, Cart, Donate, Activity
└── widgets/                  # Reusable widgets
test/                         # Cart, activity, and app flow tests
```

## Run locally

Requirements: Flutter SDK and an Android emulator or device.

```bash
git clone https://github.com/RehamAlshoubassi/circle-fashion-app.git
cd circle-fashion-app
flutter pub get
flutter run
```

Run the tests:

```bash
flutter test
```

Try the coupon code `CIRCLE10` for 10% off.

## Scope

All data is stored locally on the device. There is no backend, payment, or user accounts in this version. The landfill estimate uses an average of 0.3 kg per donated piece.

## Fonts

Poppins, Playfair Display, Tajawal, and El Messiri, all under the SIL Open Font License (see `assets/fonts`).

## Author

**Reham Alshoubassi**, [GitHub](https://github.com/RehamAlshoubassi) · [LinkedIn](https://www.linkedin.com/in/rehamalshoubassi/)
