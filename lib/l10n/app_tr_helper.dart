import 'dart:ui';
import 'package:find_medicine/l10n/app_localizations.dart';

class AppTR {
  static late AppLocalizations _instance;

  static AppLocalizations get t => _instance;

  static void update(Locale locale) {
    _instance = lookupAppLocalizations(locale);
  }
}
