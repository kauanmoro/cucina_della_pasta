import 'package:flutter/material.dart';

class Detalheslugar extends StatelessWidget {
  const Detalheslugar({super.key, required lugar});
  final Lugar lugar;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(lugar.nome),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(lugar.descricao ??  'Descrição indisponível'),
            const SizedBox(height: 20,),
            OutlinedButton(
                onPressed: (){
                  Navigator.pop(context)
                },
                child: const Text('Voltar ao Guia'))
          ],
        ),
      ),
    )
  }
}