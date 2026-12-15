import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('en'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'Circle Fashion'**
  String get appTitle;

  /// No description provided for @splashTagline.
  ///
  /// In en, this message translates to:
  /// **'Wear it, love it, pass it on'**
  String get splashTagline;

  /// No description provided for @shopTagline.
  ///
  /// In en, this message translates to:
  /// **'Shop sustainable. Donate what you no longer wear.'**
  String get shopTagline;

  /// No description provided for @navShop.
  ///
  /// In en, this message translates to:
  /// **'Shop'**
  String get navShop;

  /// No description provided for @navCart.
  ///
  /// In en, this message translates to:
  /// **'Cart'**
  String get navCart;

  /// No description provided for @navDonate.
  ///
  /// In en, this message translates to:
  /// **'Donate'**
  String get navDonate;

  /// No description provided for @navActivity.
  ///
  /// In en, this message translates to:
  /// **'Activity'**
  String get navActivity;

  /// No description provided for @categoryAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get categoryAll;

  /// No description provided for @categoryCoats.
  ///
  /// In en, this message translates to:
  /// **'Coats & Jackets'**
  String get categoryCoats;

  /// No description provided for @categoryDresses.
  ///
  /// In en, this message translates to:
  /// **'Dresses & Jumpsuits'**
  String get categoryDresses;

  /// No description provided for @categoryTops.
  ///
  /// In en, this message translates to:
  /// **'Shirts & Tops'**
  String get categoryTops;

  /// No description provided for @categoryBottoms.
  ///
  /// In en, this message translates to:
  /// **'Pants & Skirts'**
  String get categoryBottoms;

  /// No description provided for @categorySuits.
  ///
  /// In en, this message translates to:
  /// **'Blazers & Suits'**
  String get categorySuits;

  /// No description provided for @sizeLabel.
  ///
  /// In en, this message translates to:
  /// **'Size'**
  String get sizeLabel;

  /// No description provided for @addToCart.
  ///
  /// In en, this message translates to:
  /// **'Add to cart'**
  String get addToCart;

  /// No description provided for @productDetails.
  ///
  /// In en, this message translates to:
  /// **'Product details'**
  String get productDetails;

  /// No description provided for @chooseSizeFirst.
  ///
  /// In en, this message translates to:
  /// **'Please choose a size first'**
  String get chooseSizeFirst;

  /// No description provided for @addedToCart.
  ///
  /// In en, this message translates to:
  /// **'{name} ({size}) added to your cart'**
  String addedToCart(String name, String size);

  /// No description provided for @decrease.
  ///
  /// In en, this message translates to:
  /// **'Decrease'**
  String get decrease;

  /// No description provided for @increase.
  ///
  /// In en, this message translates to:
  /// **'Increase'**
  String get increase;

  /// No description provided for @remove.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get remove;

  /// No description provided for @cartTitle.
  ///
  /// In en, this message translates to:
  /// **'My Cart'**
  String get cartTitle;

  /// No description provided for @cartEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'Your cart is empty'**
  String get cartEmptyTitle;

  /// No description provided for @cartEmptyMessage.
  ///
  /// In en, this message translates to:
  /// **'Pieces you add from the shop will show up here.'**
  String get cartEmptyMessage;

  /// No description provided for @startShopping.
  ///
  /// In en, this message translates to:
  /// **'Start shopping'**
  String get startShopping;

  /// No description provided for @couponHint.
  ///
  /// In en, this message translates to:
  /// **'Coupon code'**
  String get couponHint;

  /// No description provided for @apply.
  ///
  /// In en, this message translates to:
  /// **'Apply'**
  String get apply;

  /// No description provided for @couponApplied.
  ///
  /// In en, this message translates to:
  /// **'Coupon applied: 10% off'**
  String get couponApplied;

  /// No description provided for @couponInvalid.
  ///
  /// In en, this message translates to:
  /// **'This coupon code is not valid'**
  String get couponInvalid;

  /// No description provided for @subtotal.
  ///
  /// In en, this message translates to:
  /// **'Subtotal'**
  String get subtotal;

  /// No description provided for @discountWithCode.
  ///
  /// In en, this message translates to:
  /// **'Discount ({code})'**
  String discountWithCode(String code);

  /// No description provided for @shipping.
  ///
  /// In en, this message translates to:
  /// **'Shipping'**
  String get shipping;

  /// No description provided for @free.
  ///
  /// In en, this message translates to:
  /// **'Free'**
  String get free;

  /// No description provided for @total.
  ///
  /// In en, this message translates to:
  /// **'Total'**
  String get total;

  /// No description provided for @placeOrder.
  ///
  /// In en, this message translates to:
  /// **'Place order'**
  String get placeOrder;

  /// No description provided for @placeOrderTitle.
  ///
  /// In en, this message translates to:
  /// **'Place order?'**
  String get placeOrderTitle;

  /// No description provided for @placeOrderMessage.
  ///
  /// In en, this message translates to:
  /// **'Your total is {total}. Payment is on delivery.'**
  String placeOrderMessage(String total);

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @confirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get confirm;

  /// No description provided for @orderPlaced.
  ///
  /// In en, this message translates to:
  /// **'Thank you! Your order has been placed'**
  String get orderPlaced;

  /// No description provided for @sizeAndPrice.
  ///
  /// In en, this message translates to:
  /// **'Size {size}  •  {price}'**
  String sizeAndPrice(String size, String price);

  /// No description provided for @donateTitle.
  ///
  /// In en, this message translates to:
  /// **'Donate Clothes'**
  String get donateTitle;

  /// No description provided for @donateIntro.
  ///
  /// In en, this message translates to:
  /// **'Give your clothes a second life. Fill in the form and our team will arrange the pickup.'**
  String get donateIntro;

  /// No description provided for @donorName.
  ///
  /// In en, this message translates to:
  /// **'Donor name'**
  String get donorName;

  /// No description provided for @donorNameError.
  ///
  /// In en, this message translates to:
  /// **'Please enter your name'**
  String get donorNameError;

  /// No description provided for @phoneNumber.
  ///
  /// In en, this message translates to:
  /// **'Phone number'**
  String get phoneNumber;

  /// No description provided for @phoneError.
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid phone number'**
  String get phoneError;

  /// No description provided for @clothingType.
  ///
  /// In en, this message translates to:
  /// **'Clothing type'**
  String get clothingType;

  /// No description provided for @clothingTypeError.
  ///
  /// In en, this message translates to:
  /// **'Please choose a clothing type'**
  String get clothingTypeError;

  /// No description provided for @condition.
  ///
  /// In en, this message translates to:
  /// **'Condition'**
  String get condition;

  /// No description provided for @conditionError.
  ///
  /// In en, this message translates to:
  /// **'Please choose the condition'**
  String get conditionError;

  /// No description provided for @piecesCount.
  ///
  /// In en, this message translates to:
  /// **'Number of pieces'**
  String get piecesCount;

  /// No description provided for @piecesError.
  ///
  /// In en, this message translates to:
  /// **'Enter a number from 1 to 100'**
  String get piecesError;

  /// No description provided for @notesOptional.
  ///
  /// In en, this message translates to:
  /// **'Notes (optional)'**
  String get notesOptional;

  /// No description provided for @submitDonation.
  ///
  /// In en, this message translates to:
  /// **'Submit donation'**
  String get submitDonation;

  /// No description provided for @donationThanks.
  ///
  /// In en, this message translates to:
  /// **'Thank you! We will contact you to pick up your clothes'**
  String get donationThanks;

  /// No description provided for @typeShirts.
  ///
  /// In en, this message translates to:
  /// **'Shirts'**
  String get typeShirts;

  /// No description provided for @typePants.
  ///
  /// In en, this message translates to:
  /// **'Pants'**
  String get typePants;

  /// No description provided for @typeJackets.
  ///
  /// In en, this message translates to:
  /// **'Jackets'**
  String get typeJackets;

  /// No description provided for @typeDresses.
  ///
  /// In en, this message translates to:
  /// **'Dresses'**
  String get typeDresses;

  /// No description provided for @typeCoats.
  ///
  /// In en, this message translates to:
  /// **'Coats'**
  String get typeCoats;

  /// No description provided for @typeBlazers.
  ///
  /// In en, this message translates to:
  /// **'Blazers'**
  String get typeBlazers;

  /// No description provided for @typeSkirts.
  ///
  /// In en, this message translates to:
  /// **'Skirts'**
  String get typeSkirts;

  /// No description provided for @typeJumpsuits.
  ///
  /// In en, this message translates to:
  /// **'Jumpsuits'**
  String get typeJumpsuits;

  /// No description provided for @conditionNew.
  ///
  /// In en, this message translates to:
  /// **'New'**
  String get conditionNew;

  /// No description provided for @conditionGentlyUsed.
  ///
  /// In en, this message translates to:
  /// **'Gently used'**
  String get conditionGentlyUsed;

  /// No description provided for @conditionUsed.
  ///
  /// In en, this message translates to:
  /// **'Used'**
  String get conditionUsed;

  /// No description provided for @activityTitle.
  ///
  /// In en, this message translates to:
  /// **'My Activity'**
  String get activityTitle;

  /// No description provided for @ordersTab.
  ///
  /// In en, this message translates to:
  /// **'Orders'**
  String get ordersTab;

  /// No description provided for @donationsTab.
  ///
  /// In en, this message translates to:
  /// **'Donations'**
  String get donationsTab;

  /// No description provided for @ordersPlaced.
  ///
  /// In en, this message translates to:
  /// **'Orders placed'**
  String get ordersPlaced;

  /// No description provided for @piecesDonated.
  ///
  /// In en, this message translates to:
  /// **'Pieces donated'**
  String get piecesDonated;

  /// No description provided for @noOrdersTitle.
  ///
  /// In en, this message translates to:
  /// **'No orders yet'**
  String get noOrdersTitle;

  /// No description provided for @noOrdersMessage.
  ///
  /// In en, this message translates to:
  /// **'Orders you place will be listed here.'**
  String get noOrdersMessage;

  /// No description provided for @noDonationsTitle.
  ///
  /// In en, this message translates to:
  /// **'No donations yet'**
  String get noDonationsTitle;

  /// No description provided for @noDonationsMessage.
  ///
  /// In en, this message translates to:
  /// **'Clothes you donate will be listed here.'**
  String get noDonationsMessage;

  /// No description provided for @impactTitle.
  ///
  /// In en, this message translates to:
  /// **'Your impact'**
  String get impactTitle;

  /// No description provided for @impactEmpty.
  ///
  /// In en, this message translates to:
  /// **'Donate clothes to see how much waste you save'**
  String get impactEmpty;

  /// No description provided for @impactKg.
  ///
  /// In en, this message translates to:
  /// **'{kg} kg'**
  String impactKg(String kg);

  /// No description provided for @impactMessage.
  ///
  /// In en, this message translates to:
  /// **'of clothes kept out of landfills'**
  String get impactMessage;

  /// No description provided for @orderNumber.
  ///
  /// In en, this message translates to:
  /// **'Order #{number}'**
  String orderNumber(String number);

  /// No description provided for @pendingPickup.
  ///
  /// In en, this message translates to:
  /// **'Pending pickup'**
  String get pendingPickup;

  /// No description provided for @languageTitle.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get languageTitle;

  /// No description provided for @languageSystem.
  ///
  /// In en, this message translates to:
  /// **'Phone language'**
  String get languageSystem;

  /// No description provided for @itemsCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 item} other{{count} items}}'**
  String itemsCount(int count);

  /// No description provided for @donateBannerTitle.
  ///
  /// In en, this message translates to:
  /// **'Clothes you no longer wear?'**
  String get donateBannerTitle;

  /// No description provided for @donateBannerBody.
  ///
  /// In en, this message translates to:
  /// **'Give them a second life. We\'ll pick them up.'**
  String get donateBannerBody;

  /// No description provided for @donateBannerButton.
  ///
  /// In en, this message translates to:
  /// **'Donate now'**
  String get donateBannerButton;

  /// No description provided for @categoryFavorites.
  ///
  /// In en, this message translates to:
  /// **'Favorites'**
  String get categoryFavorites;

  /// No description provided for @addFavorite.
  ///
  /// In en, this message translates to:
  /// **'Add to favorites'**
  String get addFavorite;

  /// No description provided for @removeFavorite.
  ///
  /// In en, this message translates to:
  /// **'Remove from favorites'**
  String get removeFavorite;

  /// No description provided for @noFavoritesTitle.
  ///
  /// In en, this message translates to:
  /// **'No favorites yet'**
  String get noFavoritesTitle;

  /// No description provided for @noFavoritesBody.
  ///
  /// In en, this message translates to:
  /// **'Tap the heart on any piece to save it here.'**
  String get noFavoritesBody;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['ar', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
