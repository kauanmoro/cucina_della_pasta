import 'package:cucina_della_pasta/Modelos/Receita.dart';
import 'package:cucina_della_pasta/Telas/DetalhesReceita.dart';
import 'package:cucina_della_pasta/Tema/Cores.dart';
import 'package:cucina_della_pasta/Widgets/Componentes.dart';
import 'package:flutter/material.dart';

// Cartão usado na listagem, nos resultados da pesquisa e nos favoritos.
class CartaoReceita extends StatelessWidget {
  const CartaoReceita({super.key, required this.receita});

  final Receita receita;

  @override
  Widget build(BuildContext context) {
    final dificuldade = receita.dificuldadeTexto;
    final nota = receita.notaTexto;
    final detalhes = [
      receita.tempoResumo,
      if (dificuldade != null) dificuldade,
    ].join(' • ');

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      elevation: 0,
      color: Colors.white,
      surfaceTintColor: Colors.transparent,
      shape: Cores.formaCartao,
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        // Método carregar nova página.
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => DetalhesReceita(receita: receita),
            ),
          );
        },
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ImagemReceita(url: receita.imagem, largura: 96, altura: 96),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      receita.nome,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      detalhes,
                      style: const TextStyle(
                        fontSize: 13,
                        color: Cores.textoSuave,
                      ),
                    ),
                    if (nota != null) ...[
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          const Icon(
                            Icons.star_rounded,
                            size: 16,
                            color: Cores.ouro,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            nota,
                            style: const TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.bold,
                              color: Cores.vinho,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ],
                ),
              ),
              SizedBox(
                height: 96,
                child: Align(
                  alignment: Alignment.bottomRight,
                  child: BotaoFavorito(receita: receita),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
