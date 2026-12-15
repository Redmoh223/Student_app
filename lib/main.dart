import 'package:flutter/material.dart';

import 'screens/home_screen.dart';

import 'package:provider/provider.dart';

import 'providers/modules_provider.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => ModulesProvider()..loadModules(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'ENIAD etudiant',
      home: const HomeScreen(),
    );
  }
}
