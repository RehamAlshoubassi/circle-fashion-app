import 'package:flutter/widgets.dart';

import 'activity_controller.dart';
import 'cart_controller.dart';
import 'favorites_controller.dart';
import 'language_controller.dart';

//shares the controllers with every screen
class AppScope extends InheritedWidget {
  const AppScope({
    super.key,
    required this.cart,
    required this.activity,
    required this.language,
    required this.favorites,
    required super.child,
  });

  final CartController cart;
  final ActivityController activity;
  final LanguageController language;
  final FavoritesController favorites;

  static AppScope of(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<AppScope>()!;

  @override
  bool updateShouldNotify(AppScope oldWidget) =>
      cart != oldWidget.cart ||
      activity != oldWidget.activity ||
      language != oldWidget.language ||
      favorites != oldWidget.favorites;
}
