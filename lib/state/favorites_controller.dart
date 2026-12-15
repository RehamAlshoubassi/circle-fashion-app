import 'package:flutter/foundation.dart';

import '../data/local_storage.dart';

//favorite products
class FavoritesController extends ChangeNotifier {
  FavoritesController(this._storage) : _ids = _storage.loadFavorites().toSet();

  final LocalStorage _storage;
  final Set<String> _ids;

  bool contains(String id) => _ids.contains(id);
  int get count => _ids.length;

  Future<void> toggle(String id) async {
    if (!_ids.remove(id)) _ids.add(id);
    notifyListeners();
    await _storage.saveFavorites(_ids.toList());
  }
}
