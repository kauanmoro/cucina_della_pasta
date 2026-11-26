import 'package:cucina_della_pasta/Telas/Principal.dart';
import 'package:cucina_della_pasta/Tema/Cores.dart';
import 'package:flutter/material.dart';

class CucinaApp extends StatelessWidget {
  const CucinaApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Esquema de cores gerado a partir do vinho, com as cores da marca por cima.
    final esquema = ColorScheme.fromSeed(seedColor: Cores.vinho).copyWith(
      primary: Cores.vinho,
      onPrimary: Colors.white,
      onSurface: Cores.texto,
      secondaryContainer: Cores.massa,
      onSecondaryContainer: Cores.vinho,
    );

    return MaterialApp(
      title: 'Cucina Della Pasta',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: esquema,
        useMaterial3: true,
        scaffoldBackgroundColor: Cores.creme,
        // Mesmo visual de AppBar em todas as telas (inclusive a seta de voltar).
        appBarTheme: const AppBarTheme(
          backgroundColor: Cores.vinho,
          foregroundColor: Colors.white,
          centerTitle: true,
        ),
        navigationBarTheme: const NavigationBarThemeData(
          backgroundColor: Colors.white,
          indicatorColor: Cores.massa,
        ),
      ),
      home: const Principal(),
    );
  }
}
