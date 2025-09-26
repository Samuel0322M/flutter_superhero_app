import 'package:flutter/material.dart';
import 'package:flutter_super_hero_app/screen/superhero_search.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: SuperheroSearch() 
    );
  }
}
