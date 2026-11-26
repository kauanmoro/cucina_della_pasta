import 'package:cucina_della_pasta/Estado/Favoritos.dart';
import 'package:cucina_della_pasta/Tema/Cores.dart';
import 'package:cucina_della_pasta/Widgets/CartaoReceita.dart';
import 'package:cucina_della_pasta/Widgets/Componentes.dart';
import 'package:flutter/material.dart';

// Aba Favoritos: receitas salvas durante a sessão.
class TelaFavoritos extends StatelessWidget {
  const TelaFavoritos({super.key, required this.aoExplorar});

  // Chamado pelo botão "Explorar receitas" quando não há favoritos.
  final VoidCallback aoExplorar;

  @override
  Widget build(BuildContext context) {
    // Reconstrói sozinha sempre que os favoritos mudam.
    return ListenableBuilder(
      listenable: favoritos,
      builder: (context, _) {
        final itens = favoritos.itens;

        // Estado: favoritos vazios (diferente de "sem resultados" e de erro)
        if (itens.isEmpty) {
          return Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: EstadoMensagem(
                icone: Icons.favorite_border,
                titulo: 'Nenhum favorito',
                texto: 'Marque uma receita como favorita para encontrá-la aqui.',
                rotuloBotao: 'Explorar receitas',
                aoBotao: aoExplorar,
              ),
            ),
          );
        }

        return ListView(
          padding: const EdgeInsets.all(16),
          children: [
            const Titulo('Favoritos'),
            const SizedBox(height: 4),
            Text(
              'Receitas salvas nesta sessão.',
              style: const TextStyle(fontSize: 14, color: Cores.textoSuave),
            ),
            const SizedBox(height: 16),
            for (final receita in itens) CartaoReceita(receita: receita),
            const SizedBox(height: 8),
            Text(
              'Toque no coração para remover.',
              style: const TextStyle(fontSize: 13, color: Cores.textoSuave),
            ),
          ],
        );
      },
    );
  }
}
