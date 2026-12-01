import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // États principaux (étapes 2, 3, 11 et 12)
  bool isFavorite = false;
  bool accepted = false;
  bool showDetails = true;
  bool showEmail = true;

  String savedName = 'Sara El Amrani';
  String savedFiliere = 'GINF';
  String savedEmail = 'sara.elamrani@eniad.ma';
  String message = '';

  int modificationsCount = 0;

  // Clé du formulaire et contrôleurs de texte (étape 4 + section 11)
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

  // Carte de prévisualisation du profil (étapes 5, 6, 11 et 12)
  Widget buildProfilePreview() {
    final String displayName = savedName.isNotEmpty ? savedName : 'Etudiant';
    final String displayFiliere = savedFiliere.isNotEmpty
        ? savedFiliere
        : 'Non precisee';
    final String displayEmail = savedEmail.isNotEmpty
        ? savedEmail
        : 'Non precise';

    return Card(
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
            Text('Nombre de modifications : ${modificationsCount.toString()}'),
            if (message.isNotEmpty) ...[
              const SizedBox(height: 12),
              Text(message),
            ],
          ],
        ),
      ),
    );
  }

  // Formulaire avec validation (étape 7 + section 11)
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

  // Validation et sauvegarde des données (étape 9 + section 12)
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

    setState(() {
      savedName = nameController.text.trim();
      savedFiliere = filiereController.text.trim();
      savedEmail = emailController.text.trim();
      modificationsCount += 1;
      message = 'Profil mis a jour avec succes.';
    });
  }

  // Bloc commun aux petits et grands écrans (étapes 6, 8, 9 et 11)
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

  // Assemblage responsive avec LayoutBuilder (étape 10)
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
                  Expanded(child: buildProfilePreview()),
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

  // Libération des contrôleurs (étape 4)
  @override
  void dispose() {
    nameController.dispose();
    filiereController.dispose();
    emailController.dispose();
    super.dispose();
  }
}
