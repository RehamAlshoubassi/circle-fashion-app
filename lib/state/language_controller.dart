import 'package:flutter/widgets.dart';

import '../data/local_storage.dart';

//app language, null follows the phone
class LanguageController extends ChangeNotifier {
  LanguageController(this._storage) : _code = _storage.loadLanguage();

  final LocalStorage _storage;
  String? _code;

  Locale? get locale => _code == null ? null : Locale(_code!);
  String? get code => _code;

  Future<void> choose(String? code) async {
    _code = code;
    notifyListeners();
    await _storage.saveLanguage(code);
  }
}
