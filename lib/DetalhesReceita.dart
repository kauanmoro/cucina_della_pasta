import 'package:cucina_della_pasta/Receita.dart';
import 'package:flutter/material.dart';

class DetalhesReceita extends StatelessWidget {
  const DetalhesReceita({super.key, required this.receita});

  final Receita receita;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(receita.nome),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Icon(Icons.ramen_dining, size: 80, color: Colors.red.shade700),
            const SizedBox(height: 20),
            Text(
              receita.descricao ?? 'Descrizione non disponibile',
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 16),
            Text(
              receita.preco,
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            OutlinedButton(
              child: const Text('Torna al menù'),
              onPressed: () {
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
    );
  }
}