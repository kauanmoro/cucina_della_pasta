import 'package:cucina_della_pasta/Estado/Favoritos.dart';
import 'package:cucina_della_pasta/Modelos/Receita.dart';
import 'package:cucina_della_pasta/Tema/Cores.dart';
import 'package:cucina_della_pasta/Widgets/Componentes.dart';
import 'package:flutter/material.dart';

// Detalhes de uma receita.
//
// Decisão documentada (enunciado): NÃO fazemos nova chamada a /recipes/{id}.
// A listagem e a pesquisa já devolvem o objeto COMPLETO da receita
// (ingredientes, instruções, tempos...), então ele é reaproveitado aqui.
class DetalhesReceita extends StatelessWidget {
  const DetalhesReceita({super.key, required this.receita});

  // A tela recebe a receita escolhida na tela anterior.
  final Receita receita;

  @override
  Widget build(BuildContext context) {
    final culinaria = receita.culinaria;
    final dificuldade = receita.dificuldadeTexto;
    final nota = receita.notaTexto;
    final porcoes = receita.porcoesTexto;

    // Ex.: "Italian • Fácil • 4,6 / 5" (só entra o que existe)
    final subtitulo = [
      if (culinaria != null) culinaria,
      if (dificuldade != null) dificuldade,
      if (nota != null) nota,
    ].join(' • ');

    final dados = <Widget>[
      _Dado(valor: receita.tempoValor, rotulo: receita.tempoRotulo),
      if (porcoes != null) _Dado(valor: porcoes, rotulo: 'porções'),
      ListenableBuilder(
        listenable: favoritos,
        builder: (context, _) {
          final salva = favoritos.contem(receita.id);
          return _Dado(
            valor: salva ? 'Salva' : 'Não salva',
            rotulo: 'nos favoritos',
          );
        },
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Receita'),
        actions: [
          BotaoFavorito(receita: receita, cor: Colors.white),
        ],
      ),
      // Conteúdo longo: tudo dentro de um scroll.
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ImagemReceita(
              url: receita.imagem,
              largura: double.infinity,
              altura: 220,
            ),
            const SizedBox(height: 16),
            Text(
              receita.nome,
              style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
            ),
            if (subtitulo.isNotEmpty) ...[
              const SizedBox(height: 6),
              Text(
                subtitulo,
                style: const TextStyle(fontSize: 14, color: Cores.textoSuave),
              ),
            ],
            const SizedBox(height: 16),
            Row(
              children: [
                for (var i = 0; i < dados.length; i++) ...[
                  if (i > 0) const SizedBox(width: 8),
                  Expanded(child: dados[i]),
                ],
              ],
            ),
            if (receita.tiposRefeicao.isNotEmpty) ...[
              const SizedBox(height: 12),
              Text(
                'Refeição: ${receita.tiposRefeicao.join(', ')}',
                style: const TextStyle(fontSize: 14, color: Cores.textoSuave),
              ),
            ],
            const SizedBox(height: 24),
            const Titulo('Ingredientes', tamanho: 22),
            const SizedBox(height: 8),
            if (receita.ingredientes.isEmpty)
              const Text('Ingredientes não informados.')
            else
              for (final item in receita.ingredientes) _Marcador(texto: item),
            const SizedBox(height: 24),
            const Titulo('Modo de preparo', tamanho: 22),
            const SizedBox(height: 8),
            if (receita.instrucoes.isEmpty)
              const Text('Modo de preparo não informado.')
            else
              // Ordem dos passos preservada.
              for (var i = 0; i < receita.instrucoes.length; i++)
                _Passo(numero: i + 1, texto: receita.instrucoes[i]),
            const SizedBox(height: 24),
            Text(
              'Role para ler todos os ingredientes e passos.',
              style: const TextStyle(fontSize: 13, color: Cores.textoSuave),
            ),
            const SizedBox(height: 16),
            // Método voltar para a página anterior.
            Center(
              child: OutlinedButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                child: const Text('Voltar'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// "Chip" com um valor e uma legenda (ex.: "35 min" / "tempo total").
class _Dado extends StatelessWidget {
  const _Dado({required this.valor, required this.rotulo});

  final String valor;
  final String rotulo;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Cores.massa,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            valor,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 2),
          Text(
            rotulo,
            style: const TextStyle(fontSize: 12, color: Cores.textoSuave),
          ),
        ],
      ),
    );
  }
}

class _Marcador extends StatelessWidget {
  const _Marcador({required this.texto});

  final String texto;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 7),
            child: const Icon(Icons.circle, size: 6, color: Cores.vinho),
          ),
          const SizedBox(width: 12),
          Expanded(child: Text(texto, style: const TextStyle(fontSize: 15))),
        ],
      ),
    );
  }
}

class _Passo extends StatelessWidget {
  const _Passo({required this.numero, required this.texto});

  final int numero;
  final String texto;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 26,
            height: 26,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: Cores.vinho,
              shape: BoxShape.circle,
            ),
            child: Text(
              '$numero',
              style: const TextStyle(
                color: Colors.white,
                fontSize: 13,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(child: Text(texto, style: const TextStyle(fontSize: 15))),
        ],
      ),
    );
  }
}
