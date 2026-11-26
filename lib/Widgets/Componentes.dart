import 'package:cucina_della_pasta/Estado/Favoritos.dart';
import 'package:cucina_della_pasta/Modelos/Receita.dart';
import 'package:cucina_della_pasta/Tema/Cores.dart';
import 'package:flutter/material.dart';

// Título em negrito usado nas telas.
class Titulo extends StatelessWidget {
  const Titulo(this.texto, {super.key, this.tamanho = 28});

  final String texto;
  final double tamanho;

  @override
  Widget build(BuildContext context) {
    return Text(
      texto,
      style: TextStyle(fontSize: tamanho, fontWeight: FontWeight.bold),
    );
  }
}

// Imagem da receita com alternativa visual quando não há endereço,
// enquanto carrega ou se a imagem falhar.
class ImagemReceita extends StatelessWidget {
  const ImagemReceita({
    super.key,
    required this.url,
    this.largura,
    this.altura,
  });

  final String? url;
  final double? largura;
  final double? altura;

  Widget _alternativa({Widget? filho}) {
    return Container(
      width: largura,
      height: altura,
      color: Cores.massa,
      alignment: Alignment.center,
      child: filho ??
          const Icon(Icons.ramen_dining, size: 36, color: Cores.vinhoSuave),
    );
  }

  @override
  Widget build(BuildContext context) {
    final endereco = url;
    return ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: endereco == null
          ? _alternativa()
          : Image.network(
              endereco,
              width: largura,
              height: altura,
              fit: BoxFit.cover,
              loadingBuilder: (context, filho, progresso) {
                if (progresso == null) return filho;
                return _alternativa(
                  filho: const SizedBox(
                    width: 24,
                    height: 24,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  ),
                );
              },
              errorBuilder: (context, erro, pilha) => _alternativa(),
            ),
    );
  }
}

// Coração que adiciona/remove dos favoritos. Escuta a fonte única de verdade,
// então muda sozinho em qualquer tela quando o favorito muda.
class BotaoFavorito extends StatelessWidget {
  const BotaoFavorito({super.key, required this.receita, this.cor});

  final Receita receita;
  final Color? cor;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: favoritos,
      builder: (context, _) {
        final favorita = favoritos.contem(receita.id);
        return IconButton(
          tooltip:
              favorita ? 'Remover dos favoritos' : 'Adicionar aos favoritos',
          icon: Icon(favorita ? Icons.favorite : Icons.favorite_border),
          color: cor ?? Cores.vinho,
          onPressed: () => favoritos.alternar(receita),
        );
      },
    );
  }
}

// Mensagem de estado (erro, sem resultado, favoritos vazios) com até duas ações.
class EstadoMensagem extends StatelessWidget {
  const EstadoMensagem({
    super.key,
    required this.icone,
    required this.titulo,
    required this.texto,
    this.rotuloBotao,
    this.aoBotao,
    this.rotuloSecundario,
    this.aoSecundario,
  });

  final IconData icone;
  final String titulo;
  final String texto;
  final String? rotuloBotao;
  final VoidCallback? aoBotao;
  final String? rotuloSecundario;
  final VoidCallback? aoSecundario;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 8),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: CircleAvatar(
              radius: 40,
              backgroundColor: Cores.vinhoClaro,
              child: Icon(icone, size: 36, color: Cores.vinho),
            ),
          ),
          const SizedBox(height: 24),
          Titulo(titulo, tamanho: 24),
          const SizedBox(height: 8),
          Text(
            texto,
            style: const TextStyle(fontSize: 15, color: Cores.textoSuave),
          ),
          if (rotuloBotao != null) ...[
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: aoBotao,
                child: Text(rotuloBotao!),
              ),
            ),
          ],
          if (rotuloSecundario != null) ...[
            const SizedBox(height: 8),
            SizedBox(
              width: double.infinity,
              child: TextButton(
                onPressed: aoSecundario,
                child: Text(rotuloSecundario!),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

// Feedback de carregamento: cartões "esqueleto" + texto.
class CarregandoLista extends StatelessWidget {
  const CarregandoLista({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        for (var i = 0; i < 3; i++) const _CartaoEsqueleto(),
        const SizedBox(height: 8),
        const Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(
              width: 18,
              height: 18,
              child: CircularProgressIndicator(strokeWidth: 2),
            ),
            SizedBox(width: 12),
            Text('Carregando receitas…'),
          ],
        ),
      ],
    );
  }
}

class _CartaoEsqueleto extends StatelessWidget {
  const _CartaoEsqueleto();

  @override
  Widget build(BuildContext context) {
    Widget barra(double largura) {
      return Container(
        width: largura,
        height: 12,
        decoration: BoxDecoration(
          color: Cores.massa,
          borderRadius: BorderRadius.circular(6),
        ),
      );
    }

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      elevation: 0,
      color: Colors.white,
      surfaceTintColor: Colors.transparent,
      shape: Cores.formaCartao,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            Container(
              width: 96,
              height: 96,
              decoration: BoxDecoration(
                color: Cores.massa,
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  barra(140),
                  const SizedBox(height: 10),
                  barra(110),
                  const SizedBox(height: 10),
                  barra(70),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
