import 'package:flutter/widgets.dart';

import 'app_localizations.dart';

//short way to reach the texts
extension L10nContext on BuildContext {
  AppLocalizations get l10n => AppLocalizations.of(this);
  bool get isArabic => Localizations.localeOf(this).languageCode == 'ar';
}
