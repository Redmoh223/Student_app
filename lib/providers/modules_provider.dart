import 'package:flutter/foundation.dart';

import '../models/teaching_module.dart';
import '../services/module_service.dart';

class ModulesProvider extends ChangeNotifier {
  final ModuleService _service = ModuleService();
  List<TeachingModule> modules = [];
  bool isLoading = false;
  String? error;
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

  Future<void> loadModules() async {
    if (isLoading) return;
    isLoading = true;
    error = null;
    notifyListeners();
    try {
      modules = await _service.fetchModules();
      final codes = modules.map((m) => m.code).toSet();
      _favorites.retainAll(codes);
    } catch (e) {
      error = 'Impossible de charger les modules';
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }
}
