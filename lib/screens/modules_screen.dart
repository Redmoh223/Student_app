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
  final List<TeachingModule> _modules = const [
    TeachingModule(
      code: 'M01',
      titre: 'Flutter',
      filiere: 'GINF',
      description: 'Applications mobiles multiplateformes.',
      volumeHeures: 39,
    ),
    TeachingModule(
      code: 'M02',
      titre: 'Machine Learning',
      filiere: 'IA',
      description: 'Introduction aux modeles predictifs.',
      volumeHeures: 42,
    ),
    TeachingModule(
      code: 'M03',
      titre: 'Reseaux',
      filiere: 'IRSI',
      description: 'Reseaux et protocoles de communication.',
      volumeHeures: 36,
    ),
    TeachingModule(
      code: 'M04',
      titre: 'Bases de donnees',
      filiere: 'GINF',
      description: 'Modelisation et interrogation des donnees.',
      volumeHeures: 40,
    ),
  ];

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
        ? _modules
        : _modules.where((m) => favorites.isFavorite(m.code)).toList();

    return Scaffold(
      appBar: AppBar(title: Text(_selectedIndex == 0 ? 'Modules' : 'Favoris')),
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
            Expanded(
              child: visibleModules.isEmpty
                  ? Center(
                      child: Text(
                        _selectedIndex == 0 ? 'Aucun module' : 'Aucun favori',
                      ),
                    )
                  : ListView.builder(
                      itemCount: visibleModules.length,
                      itemBuilder: (context, index) {
                        final module = visibleModules[index];
                        final favorite = favorites.isFavorite(module.code);

                        return Card(
                          child: ListTile(
                            leading: CircleAvatar(
                              child: Icon(
                                favorite ? Icons.favorite : Icons.menu_book,
                                color: favorite ? Colors.red : null,
                              ),
                            ),
                            title: Text(module.titre),
                            subtitle: Text(
                              '${module.filiere} - ${module.volumeHeures} h',
                            ),
                            trailing: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                IconButton(
                                  tooltip: favorite
                                      ? 'Retirer des favoris'
                                      : 'Ajouter aux favoris',
                                  onPressed: () => context
                                      .read<ModulesProvider>()
                                      .toggleFavorite(module.code),
                                  icon: Icon(
                                    favorite
                                        ? Icons.favorite
                                        : Icons.favorite_border,
                                    color: favorite ? Colors.red : null,
                                  ),
                                ),
                                const Icon(Icons.chevron_right),
                              ],
                            ),
                            onTap: () => _openModule(module),
                          ),
                        );
                      },
                    ),
            ),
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
}
