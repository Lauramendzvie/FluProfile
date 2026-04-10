import 'package:flutter/material.dart';
import 'screens/tela_home.dart';
import 'screens/tela_fotos.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: '/home', 
      routes: {
        '/home': (context) => const TelaHome(),
        '/fotos': (context) => const TelaFotos(),
      },
    );
  }
}