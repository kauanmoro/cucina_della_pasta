import 'package:cucina_della_pasta/Modelos/Receita.dart';
import 'package:cucina_della_pasta/Servicos/ApiReceitas.dart';
import 'package:cucina_della_pasta/Telas/Pesquisa.dart';
import 'package:cucina_della_pasta/Tema/Cores.dart';
import 'package:cucina_della_pasta/Widgets/CartaoReceita.dart';
import 'package:cucina_della_pasta/Widgets/Componentes.dart';
import 'package:flutter/material.dart';

// Aba Explorar: identidade do app, acesso à pesquisa e listagem de receitas.
class Explorar extends StatefulWidget {
  const Explorar({super.key});

  @override
  State<Explorar> createState() => _ExplorarState();
}

class _ExplorarState extends State<Explorar> {
  List<Receita> _receitas = [];
  ErroApi? _erro;
  bool _carregando = false;

  @override
  void initState() {
    super.initState();
    // A busca inicial acontece UMA vez, na primeira abertura. O build() nunca
    // dispara requisição, então reconstruir a tela não repete a chamada.
    _carregando = true;
    _buscar();
  }

  void _tentarNovamente() {
    // Evita cliques repetidos: se já está carregando, não faz nada.
    if (_carregando) return;
    setState(() {
      _carregando = true;
      _erro = null;
    });
    _buscar();
  }

  Future<void> _buscar() async {
    try {
      final receitas = await ApiReceitas.listarIniciais();
      if (!mounted) return;
      setState(() {
        _receitas = receitas;
        _carregando = false;
      });
    } on ErroApi catch (erro) {
      if (!mounted) return;
      setState(() {
        _erro = erro;
        _carregando = false;
      });
    }
  }

  void _abrirPesquisa() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const Pesquisa()),
    );
  }

  @override
  Widget build(BuildContext context) {
    // Estado: carregando
    if (_carregando) {
      return ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          Titulo('Explorar receitas'),
          SizedBox(height: 16),
          CarregandoLista(),
        ],
      );
    }

    // Estado: erro (rede, status ou corpo incompatível)
    final erro = _erro;
    if (erro != null) {
      return Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: EstadoMensagem(
            icone: Icons.priority_high,
            titulo: 'Não foi possível carregar as receitas.',
            texto: erro.mensagem,
            rotuloBotao: 'Tentar novamente',
            aoBotao: _tentarNovamente,
          ),
        ),
      );
    }

    // Estado: receitas carregadas
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const _Faixa(),
        const SizedBox(height: 20),
        const Titulo('Receitas'),
        const SizedBox(height: 4),
        Text(
          'Pesquise uma receita pelo nome.',
          style: const TextStyle(fontSize: 14, color: Cores.textoSuave),
        ),
        const SizedBox(height: 16),
        // Campo "de vitrine": ao tocar, abre a tela de pesquisa.
        TextField(
          readOnly: true,
          onTap: _abrirPesquisa,
          decoration: const InputDecoration(
            prefixIcon: Icon(Icons.search),
            hintText: 'Buscar pelo nome',
            border: OutlineInputBorder(
              borderRadius: BorderRadius.all(Radius.circular(12)),
            ),
          ),
        ),
        const SizedBox(height: 12),
        FilledButton(
          onPressed: _abrirPesquisa,
          child: const Text('Buscar receitas'),
        ),
        const SizedBox(height: 24),
        const Titulo('Receitas disponíveis', tamanho: 20),
        const SizedBox(height: 4),
        Text(
          'Selecione uma receita para ver o preparo.',
          style: const TextStyle(fontSize: 14, color: Cores.textoSuave),
        ),
        const SizedBox(height: 16),
        if (_receitas.isEmpty)
          EstadoMensagem(
            icone: Icons.restaurant_menu,
            titulo: 'Nenhuma receita disponível',
            texto: 'O servidor não retornou receitas agora.',
            rotuloBotao: 'Tentar novamente',
            aoBotao: _tentarNovamente,
          )
        else
          for (final receita in _receitas) CartaoReceita(receita: receita),
      ],
    );
  }
}

// Faixa de identidade do app (RF01): nome, frase e ícone.
class _Faixa extends StatelessWidget {
  const _Faixa();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: const BoxDecoration(
        color: Cores.vinho,
        borderRadius: BorderRadius.all(Radius.circular(16)),
      ),
      child: const Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Cucina Della Pasta',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 6),
                Text(
                  'Massas e receitas italianas, do jeito da nonna.',
                  style: const TextStyle(color: Cores.massa, fontSize: 14),
                ),
              ],
            ),
          ),
          SizedBox(width: 12),
          Icon(Icons.ramen_dining, size: 56, color: Cores.massa),
        ],
      ),
    );
  }
}
