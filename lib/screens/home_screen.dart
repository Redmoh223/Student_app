import 'package:flutter/material.dart';

import 'modules_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  static const int maxNameLength = 50;

  bool isFavorite = false;
  bool accepted = false;
  bool showDetails = true;
  bool showEmail = true;

  String savedName = 'Sara El Amrani';
  String savedFiliere = 'GINF';
  String savedEmail = 'sara.elamrani@eniad.ma';
  String message = '';

  int modificationsCount = 0;

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final TextEditingController nameController = TextEditingController(
    text: 'Sara El Amrani',
  );
  final TextEditingController filiereController = TextEditingController(
    text: 'GINF',
  );
  final TextEditingController emailController = TextEditingController(
    text: 'sara.elamrani@eniad.ma',
  );

  Widget _buildCatalogButton() {
    return FilledButton.icon(
      onPressed: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const ModulesScreen()),
        );
      },
      icon: const Icon(Icons.menu_book),
      label: const Text('Catalogue des modules'),
    );
  }

  Widget buildProfilePreview() {
    final String displayName = savedName.isNotEmpty ? savedName : 'Etudiant';
    final String displayFiliere = savedFiliere.isNotEmpty
        ? savedFiliere
        : 'Non precisee';
    final String displayEmail = savedEmail.isNotEmpty
        ? savedEmail
        : 'Non precise';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const CircleAvatar(radius: 28, child: Icon(Icons.person)),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        displayName,
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    IconButton(
                      onPressed: () {
                        setState(() {
                          isFavorite = !isFavorite;
                        });
                      },
                      icon: Icon(
                        isFavorite ? Icons.favorite : Icons.favorite_border,
                        color: isFavorite ? Colors.red : null,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                if (showDetails) Text('Filiere : $displayFiliere'),
                if (showEmail) ...[
                  const SizedBox(height: 6),
                  Text('Email academique : $displayEmail'),
                ],
                const SizedBox(height: 8),
                Text(
                  'Nombre de modifications : ${modificationsCount.toString()}',
                ),
                if (message.isNotEmpty) ...[
                  const SizedBox(height: 12),
                  Text(message),
                ],
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        _buildCatalogButton(),
      ],
    );
  }

  Widget buildProfileForm() {
    return Form(
      key: formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          TextFormField(
            controller: nameController,
            decoration: const InputDecoration(
              labelText: 'Nom complet',
              border: OutlineInputBorder(),
            ),
            validator: (value) {
              final String trimmed = value?.trim() ?? '';
              if (trimmed.isEmpty) {
                return 'Nom obligatoire';
              }
              if (trimmed.length < 3) {
                return 'Au moins 3 caracteres';
              }
              if (trimmed.length > 30) {
                return 'Au plus 30 caracteres';
              }
              final RegExp nameRegExp = RegExp(r"^[a-zA-ZÀ-ÿ\s'-]+$");
              if (!nameRegExp.hasMatch(trimmed)) {
                return 'Le nom ne doit contenir que des lettres';
              }
              return null;
            },
          ),
          const SizedBox(height: 12),
          TextFormField(
            controller: filiereController,
            decoration: const InputDecoration(
              labelText: 'Filiere',
              border: OutlineInputBorder(),
            ),
            validator: (value) {
              final String trimmed = value?.trim() ?? '';
              if (trimmed.isEmpty) {
                return 'Filiere obligatoire';
              }
              if (trimmed.length < 2) {
                return 'Au moins 2 caracteres';
              }
              if (trimmed.length > 30) {
                return 'Au plus 30 caracteres';
              }
              return null;
            },
          ),
          const SizedBox(height: 12),
          TextFormField(
            controller: emailController,
            keyboardType: TextInputType.emailAddress,
            decoration: const InputDecoration(
              labelText: 'Email academique',
              border: OutlineInputBorder(),
            ),
            validator: (value) {
              final String trimmed = value?.trim() ?? '';
              if (trimmed.isEmpty) {
                return 'Email obligatoire';
              }
              if (!trimmed.contains('@')) {
                return 'Email invalide';
              }
              return null;
            },
          ),
        ],
      ),
    );
  }

  void saveProfile() {
    final bool isValid = formKey.currentState?.validate() ?? false;
    if (!isValid) {
      return;
    }

    if (!accepted) {
      setState(() {
        message = 'Veuillez confirmer les informations.';
      });
      return;
    }

    final String nextName = nameController.text.trim();
    final String nextFiliere = filiereController.text.trim();
    final String nextEmail = emailController.text.trim();

    final bool hasChanges =
        nextName != savedName ||
        nextFiliere != savedFiliere ||
        nextEmail != savedEmail;

    if (!hasChanges) {
      setState(() {
        message = 'Aucun changement detecte.';
      });
      return;
    }

    setState(() {
      savedName = nextName;
      savedFiliere = nextFiliere;
      savedEmail = nextEmail;
      modificationsCount += 1;
      message = 'Profil mis a jour avec succes.';
    });
  }

  List<Widget> _buildFormControls() {
    return [
      buildProfileForm(),
      const SizedBox(height: 12),
      SwitchListTile(
        title: const Text('Afficher les details'),
        value: showDetails,
        onChanged: (value) {
          setState(() {
            showDetails = value;
          });
        },
      ),
      SwitchListTile(
        title: const Text("Afficher l'email academique"),
        value: showEmail,
        onChanged: (value) {
          setState(() {
            showEmail = value;
          });
        },
      ),
      CheckboxListTile(
        contentPadding: EdgeInsets.zero,
        title: const Text('Je confirme les informations saisies'),
        value: accepted,
        onChanged: (value) {
          setState(() {
            accepted = value ?? false;
          });
        },
      ),
      const SizedBox(height: 8),
      FilledButton.icon(
        onPressed: saveProfile,
        icon: const Icon(Icons.save),
        label: const Text('Enregistrer'),
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('ENIAD Student App')),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: LayoutBuilder(
            builder: (context, constraints) {
              if (constraints.maxWidth < 700) {
                return ListView(
                  children: [
                    buildProfilePreview(),
                    const SizedBox(height: 20),
                    ..._buildFormControls(),
                  ],
                );
              }

              return Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: SingleChildScrollView(child: buildProfilePreview()),
                  ),
                  const SizedBox(width: 24),
                  Expanded(child: ListView(children: _buildFormControls())),
                ],
              );
            },
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    nameController.dispose();
    filiereController.dispose();
    emailController.dispose();
    super.dispose();
  }
}
