import 'package:cucina_della_pasta/Principal.dart';
import 'package:flutter/material.dart';

class CucinaApp extends StatelessWidget {
  const CucinaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Cucina Della Pasta',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.red),
        useMaterial3: true,
        appBarTheme: AppBarTheme(
          backgroundColor: Colors.red.shade700,
          foregroundColor: Colors.white,
          centerTitle: true,
        ),
      ),
      home: const Principal(),
    );
  }
}