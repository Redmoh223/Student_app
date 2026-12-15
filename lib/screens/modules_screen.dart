import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/modules_provider.dart';
import '../models/teaching_module.dart';
import 'module_detail_screen.dart';

class ModulesScreen extends StatefulWidget {
  const ModulesScreen({super.key});

  @override
  State<ModulesScreen> createState() => _ModulesScreenState();
}

class _ModulesScreenState extends State<ModulesScreen> {
  int _selectedIndex = 0;

  void _openModule(TeachingModule module) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => ModuleDetailScreen(module: module)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final favorites = context.watch<ModulesProvider>();
    final visibleModules = _selectedIndex == 0
        ? favorites.modules
        : favorites.modules.where((m) => favorites.isFavorite(m.code)).toList();

    return Scaffold(
      appBar: AppBar(
        title: Text(_selectedIndex == 0 ? 'Modules' : 'Favoris'),
        actions: [
          IconButton(
            tooltip: 'Actualiser',
            icon: const Icon(Icons.refresh),
            onPressed: favorites.isLoading
                ? null
                : () {
                    context.read<ModulesProvider>().loadModules();
                  },
          ),
        ],
      ),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.all(16),
              child: Text(
                _selectedIndex == 0
                    ? 'Catalogue des modules'
                    : '${favorites.favoritesCount} favori(s)',
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            Consumer<ModulesProvider>(
              builder: (context, favorites, child) {
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Card(
                    child: ListTile(
                      leading: const Icon(Icons.favorite, color: Colors.red),
                      title: const Text('Mes favoris'),
                      trailing: Text('${favorites.favoritesCount}'),
                    ),
                  ),
                );
              },
            ),
            Expanded(child: _buildModulesList(favorites, visibleModules)),
          ],
        ),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.menu_book_outlined),
            selectedIcon: Icon(Icons.menu_book),
            label: 'Modules',
          ),
          NavigationDestination(
            icon: Icon(Icons.favorite_border),
            selectedIcon: Icon(Icons.favorite),
            label: 'Favoris',
          ),
        ],
      ),
    );
  }

  Widget _buildModulesList(
    ModulesProvider favorites,
    List<TeachingModule> visibleModules,
  ) {
    if (favorites.isLoading) {
      return const Center(child: CircularProgressIndicator());
    }
    if (favorites.error != null) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(favorites.error!),
            FilledButton(
              onPressed: () => context.read<ModulesProvider>().loadModules(),
              child: const Text('Reessayer'),
            ),
          ],
        ),
      );
    }
    if (visibleModules.isEmpty) {
      return Center(
        child: Text(_selectedIndex == 0 ? 'Aucun module' : 'Aucun favori'),
      );
    }
    return ListView.builder(
      itemCount: visibleModules.length,
      itemBuilder: (context, index) {
        final module = visibleModules[index];
        final favorite = favorites.isFavorite(module.code);
        return Card(
          child: ListTile(
            leading: CircleAvatar(
              child: Icon(favorite ? Icons.favorite : Icons.menu_book),
            ),
            title: Text(module.titre),
            subtitle: Text(
              '${module.filiere} - '
              '${module.volumeHeures} h',
            ),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => _openModule(module),
          ),
        );
      },
    );
  }
}
