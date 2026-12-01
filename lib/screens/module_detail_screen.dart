import "package:flutter/material.dart";

import '../models/teaching_module.dart';

class ModuleDetailScreen extends StatelessWidget {
  final TeachingModule module;
  final bool isFavorite;
  const ModuleDetailScreen({
    super.key,
    required this.module,
    required this.isFavorite,
  });
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(module.titre)),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Icon(Icons.menu_book, size: 64),
              const SizedBox(height: 18),
              Text(
                module.titre,
                style: const TextStyle(
                  fontSize: 25,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 12),
              Text('Code : ${module.code}'),
              Text('Filiere : ${module.filiere}'),
              Text('Volume : ${module.volumeHeures} h'),
              const SizedBox(height: 18),
              Text(module.description),
              const Spacer(),
              FilledButton.icon(
                onPressed: () {
                  Navigator.pop<bool>(context, !isFavorite);
                },
                icon: Icon(isFavorite ? Icons.favorite : Icons.favorite_border),
                label: Text(
                  isFavorite ? 'Retirer des favoris' : 'Ajouter aux favoris',
                ),
              ),
              const SizedBox(height: 8),
              OutlinedButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Retour sans enregistrer'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
