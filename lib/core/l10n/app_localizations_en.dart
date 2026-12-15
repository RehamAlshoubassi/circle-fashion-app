// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Circle Fashion';

  @override
  String get splashTagline => 'Wear it, love it, pass it on';

  @override
  String get shopTagline => 'Shop sustainable. Donate what you no longer wear.';

  @override
  String get navShop => 'Shop';

  @override
  String get navCart => 'Cart';

  @override
  String get navDonate => 'Donate';

  @override
  String get navActivity => 'Activity';

  @override
  String get categoryAll => 'All';

  @override
  String get categoryCoats => 'Coats & Jackets';

  @override
  String get categoryDresses => 'Dresses & Jumpsuits';

  @override
  String get categoryTops => 'Shirts & Tops';

  @override
  String get categoryBottoms => 'Pants & Skirts';

  @override
  String get categorySuits => 'Blazers & Suits';

  @override
  String get sizeLabel => 'Size';

  @override
  String get addToCart => 'Add to cart';

  @override
  String get productDetails => 'Product details';

  @override
  String get chooseSizeFirst => 'Please choose a size first';

  @override
  String addedToCart(String name, String size) {
    return '$name ($size) added to your cart';
  }

  @override
  String get decrease => 'Decrease';

  @override
  String get increase => 'Increase';

  @override
  String get remove => 'Remove';

  @override
  String get cartTitle => 'My Cart';

  @override
  String get cartEmptyTitle => 'Your cart is empty';

  @override
  String get cartEmptyMessage =>
      'Pieces you add from the shop will show up here.';

  @override
  String get startShopping => 'Start shopping';

  @override
  String get couponHint => 'Coupon code';

  @override
  String get apply => 'Apply';

  @override
  String get couponApplied => 'Coupon applied: 10% off';

  @override
  String get couponInvalid => 'This coupon code is not valid';

  @override
  String get subtotal => 'Subtotal';

  @override
  String discountWithCode(String code) {
    return 'Discount ($code)';
  }

  @override
  String get shipping => 'Shipping';

  @override
  String get free => 'Free';

  @override
  String get total => 'Total';

  @override
  String get placeOrder => 'Place order';

  @override
  String get placeOrderTitle => 'Place order?';

  @override
  String placeOrderMessage(String total) {
    return 'Your total is $total. Payment is on delivery.';
  }

  @override
  String get cancel => 'Cancel';

  @override
  String get confirm => 'Confirm';

  @override
  String get orderPlaced => 'Thank you! Your order has been placed';

  @override
  String sizeAndPrice(String size, String price) {
    return 'Size $size  •  $price';
  }

  @override
  String get donateTitle => 'Donate Clothes';

  @override
  String get donateIntro =>
      'Give your clothes a second life. Fill in the form and our team will arrange the pickup.';

  @override
  String get donorName => 'Donor name';

  @override
  String get donorNameError => 'Please enter your name';

  @override
  String get phoneNumber => 'Phone number';

  @override
  String get phoneError => 'Please enter a valid phone number';

  @override
  String get clothingType => 'Clothing type';

  @override
  String get clothingTypeError => 'Please choose a clothing type';

  @override
  String get condition => 'Condition';

  @override
  String get conditionError => 'Please choose the condition';

  @override
  String get piecesCount => 'Number of pieces';

  @override
  String get piecesError => 'Enter a number from 1 to 100';

  @override
  String get notesOptional => 'Notes (optional)';

  @override
  String get submitDonation => 'Submit donation';

  @override
  String get donationThanks =>
      'Thank you! We will contact you to pick up your clothes';

  @override
  String get typeShirts => 'Shirts';

  @override
  String get typePants => 'Pants';

  @override
  String get typeJackets => 'Jackets';

  @override
  String get typeDresses => 'Dresses';

  @override
  String get typeCoats => 'Coats';

  @override
  String get typeBlazers => 'Blazers';

  @override
  String get typeSkirts => 'Skirts';

  @override
  String get typeJumpsuits => 'Jumpsuits';

  @override
  String get conditionNew => 'New';

  @override
  String get conditionGentlyUsed => 'Gently used';

  @override
  String get conditionUsed => 'Used';

  @override
  String get activityTitle => 'My Activity';

  @override
  String get ordersTab => 'Orders';

  @override
  String get donationsTab => 'Donations';

  @override
  String get ordersPlaced => 'Orders placed';

  @override
  String get piecesDonated => 'Pieces donated';

  @override
  String get noOrdersTitle => 'No orders yet';

  @override
  String get noOrdersMessage => 'Orders you place will be listed here.';

  @override
  String get noDonationsTitle => 'No donations yet';

  @override
  String get noDonationsMessage => 'Clothes you donate will be listed here.';

  @override
  String get impactTitle => 'Your impact';

  @override
  String get impactEmpty => 'Donate clothes to see how much waste you save';

  @override
  String impactKg(String kg) {
    return '$kg kg';
  }

  @override
  String get impactMessage => 'of clothes kept out of landfills';

  @override
  String orderNumber(String number) {
    return 'Order #$number';
  }

  @override
  String get pendingPickup => 'Pending pickup';

  @override
  String get languageTitle => 'Language';

  @override
  String get languageSystem => 'Phone language';

  @override
  String itemsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items',
      one: '1 item',
    );
    return '$_temp0';
  }

  @override
  String get donateBannerTitle => 'Clothes you no longer wear?';

  @override
  String get donateBannerBody =>
      'Give them a second life. We\'ll pick them up.';

  @override
  String get donateBannerButton => 'Donate now';

  @override
  String get categoryFavorites => 'Favorites';

  @override
  String get addFavorite => 'Add to favorites';

  @override
  String get removeFavorite => 'Remove from favorites';

  @override
  String get noFavoritesTitle => 'No favorites yet';

  @override
  String get noFavoritesBody => 'Tap the heart on any piece to save it here.';
}
