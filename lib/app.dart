import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import 'core/l10n/app_localizations.dart';
import 'core/theme/app_theme.dart';
import 'data/local_storage.dart';
import 'screens/splash_screen.dart';
import 'state/activity_controller.dart';
import 'state/app_scope.dart';
import 'state/cart_controller.dart';
import 'state/favorites_controller.dart';
import 'state/language_controller.dart';

class CircleApp extends StatefulWidget {
  const CircleApp({super.key, required this.storage});

  final LocalStorage storage;

  @override
  State<CircleApp> createState() => _CircleAppState();
}

class _CircleAppState extends State<CircleApp> {
  late final cart = CartController(widget.storage);
  late final activity = ActivityController(widget.storage);
  late final language = LanguageController(widget.storage);
  late final favorites = FavoritesController(widget.storage);

  @override
  void dispose() {
    cart.dispose();
    activity.dispose();
    language.dispose();
    favorites.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AppScope(
      cart: cart,
      activity: activity,
      language: language,
      favorites: favorites,
      child: ListenableBuilder(
        listenable: language,
        builder: (context, _) => MaterialApp(
          onGenerateTitle: (context) => AppLocalizations.of(context).appTitle,
          debugShowCheckedModeBanner: false,
          theme: AppTheme.light,
          locale: language.locale,
          supportedLocales: const [Locale('en'), Locale('ar')],
          localizationsDelegates: const [
            AppLocalizations.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          //arabic text a bit larger
          builder: (context, child) {
            final arabic = Localizations.localeOf(context).languageCode == 'ar';
            if (!arabic) return child!;
            final media = MediaQuery.of(context);
            return MediaQuery(
              data: media.copyWith(
                textScaler: TextScaler.linear(media.textScaler.scale(1) * 1.1),
              ),
              child: child!,
            );
          },
          home: const SplashScreen(),
        ),
      ),
    );
  }
}
