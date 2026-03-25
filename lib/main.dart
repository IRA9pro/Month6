import 'package:flutter/material.dart';
import 'package:month6/widgets/character_screen.dart';

import 'data/injection.dart';

void main() {
  configureDependencies();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Rick and Morty',
      home: const CharacterScreen(),
    );
  }
}
