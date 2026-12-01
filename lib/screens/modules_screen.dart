import 'package:flutter/material.dart';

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

  final Set<String> _favorites = {};
  int _selectedIndex = 0;

  Future<void> _openModule(TeachingModule module) async {
    final bool? result = await Navigator.push<bool>(
      context,
      MaterialPageRoute(
        builder: (_) => ModuleDetailScreen(
          module: module,
          isFavorite: _favorites.contains(module.code),
        ),
      ),
    );

    if (!mounted || result == null) return;

    setState(() {
      if (result) {
        _favorites.add(module.code);
      } else {
        _favorites.remove(module.code);
      }
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          result
              ? '${module.titre} ajoute aux favoris'
              : '${module.titre} retire des favoris',
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final visibleModules = _selectedIndex == 0
        ? _modules
        : _modules.where((m) => _favorites.contains(m.code)).toList();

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
                    : '${_favorites.length} favori(s)',
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            Expanded(
              child: visibleModules.isEmpty
                  ? const Center(child: Text('Aucun favori'))
                  : ListView.builder(
                      itemCount: visibleModules.length,
                      itemBuilder: (context, index) {
                        final module = visibleModules[index];
                        final favorite = _favorites.contains(module.code);

                        return Card(
                          child: ListTile(
                            leading: CircleAvatar(
                              child: Icon(
                                favorite ? Icons.favorite : Icons.menu_book,
                              ),
                            ),
                            title: Text(module.titre),
                            subtitle: Text(
                              '${module.filiere} - ${module.volumeHeures} h',
                            ),
                            trailing: const Icon(Icons.chevron_right),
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
