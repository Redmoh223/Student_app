import 'package:flutter/foundation.dart';

class ModulesProvider extends ChangeNotifier {
  final Set<String> _favorites = <String>{};
  int get favoritesCount => _favorites.length;
  bool isFavorite(String code) => _favorites.contains(code);
  void toggleFavorite(String code) {
    if (_favorites.contains(code)) {
      _favorites.remove(code);
    } else {
      _favorites.add(code);
    }
    notifyListeners();
  }
}
