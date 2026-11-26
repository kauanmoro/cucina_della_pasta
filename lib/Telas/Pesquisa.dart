import 'package:cucina_della_pasta/Modelos/Receita.dart';
import 'package:cucina_della_pasta/Servicos/ApiReceitas.dart';
import 'package:cucina_della_pasta/Tema/Cores.dart';
import 'package:cucina_della_pasta/Widgets/CartaoReceita.dart';
import 'package:cucina_della_pasta/Widgets/Componentes.dart';
import 'package:flutter/material.dart';

// Tela de pesquisa por nome (consulta remota na API).
//
// Como o contexto da consulta é conservado (RF09): os detalhes abrem POR CIMA
// desta tela (Navigator.push). Ao voltar (Navigator.pop), esta tela continua
// exatamente como estava: texto, resultados e rolagem.
class Pesquisa extends StatefulWidget {
  const Pesquisa({super.key});

  @override
  State<Pesquisa> createState() => _PesquisaState();
}

class _PesquisaState extends State<Pesquisa> {
  final TextEditingController _controller = TextEditingController();
  final FocusNode _foco = FocusNode();

  String? _erroCampo; // erro de validação do campo
  String? _termoPesquisado; // último termo válido enviado
  List<Receita>? _resultados; // null = ainda não pesquisou
  ErroApi? _erroApi; // falha na consulta
  bool _carregando = false;

  // Identifica a consulta mais recente. Se o usuário limpar a pesquisa
  // enquanto uma resposta antiga ainda chega, ela é descartada.
  int _requisicao = 0;

  @override
  void dispose() {
    _controller.dispose();
    _foco.dispose();
    super.dispose();
  }

  Future<void> _pesquisar() async {
    // Evita cliques repetidos: uma consulta por vez.
    if (_carregando) return;

    // Trata espaços nas pontas: "  lasagna  " vira "lasagna".
    final termo = _controller.text.trim();

    // Consulta vazia (ou só espaços): mostra o erro e NÃO inicia pesquisa.
    if (termo.isEmpty) {
      setState(() => _erroCampo = 'Digite um nome para pesquisar.');
      return;
    }

    FocusScope.of(context).unfocus();
    // Mostra no campo o termo já sem os espaços das pontas.
    _controller.value = TextEditingValue(
      text: termo,
      selection: TextSelection.collapsed(offset: termo.length),
    );

    final minhaRequisicao = ++_requisicao;
    setState(() {
      _erroCampo = null;
      _erroApi = null;
      _resultados = null;
      _termoPesquisado = termo;
      _carregando = true;
    });

    try {
      final resultados = await ApiReceitas.pesquisar(termo);
      if (!mounted || minhaRequisicao != _requisicao) return;
      setState(() {
        _resultados = resultados;
        _carregando = false;
      });
    } on ErroApi catch (erro) {
      if (!mounted || minhaRequisicao != _requisicao) return;
      setState(() {
        _erroApi = erro;
        _carregando = false;
      });
    }
  }

  // Forma explícita de limpar e voltar ao estado inicial da pesquisa.
  void _limpar() {
    _requisicao++; // descarta qualquer resposta que ainda esteja chegando
    _controller.clear();
    setState(() {
      _erroCampo = null;
      _erroApi = null;
      _resultados = null;
      _termoPesquisado = null;
      _carregando = false;
    });
  }

  void _alterarPesquisa() {
    _foco.requestFocus();
    _controller.selection = TextSelection(
      baseOffset: 0,
      extentOffset: _controller.text.length,
    );
  }

  List<Widget> _conteudo() {
    // Estado: carregando
    if (_carregando) return const [CarregandoLista()];

    // Estado: falha na consulta (rede, status ou corpo incompatível)
    final erroApi = _erroApi;
    if (erroApi != null) {
      return [
        EstadoMensagem(
          icone: Icons.priority_high,
          titulo: 'Não foi possível pesquisar.',
          texto: erroApi.mensagem,
          rotuloBotao: 'Tentar novamente',
          aoBotao: _pesquisar,
          rotuloSecundario: 'Limpar pesquisa',
          aoSecundario: _limpar,
        ),
      ];
    }

    final resultados = _resultados;
    final termo = _termoPesquisado;

    // Estado: ainda não pesquisou
    if (resultados == null || termo == null) {
      return [
        Text(
          'Você pode buscar por parte do nome da receita.',
          style: const TextStyle(fontSize: 14, color: Cores.textoSuave),
        ),
      ];
    }

    // Estado: busca sem correspondências (diferente de falha de rede)
    if (resultados.isEmpty) {
      return [
        EstadoMensagem(
          icone: Icons.search,
          titulo: 'Nenhum resultado',
          texto: 'Não encontramos receitas para esse nome. Tente outro termo.',
          rotuloBotao: 'Alterar pesquisa',
          aoBotao: _alterarPesquisa,
          rotuloSecundario: 'Ver todas as receitas',
          aoSecundario: () => Navigator.pop(context),
        ),
      ];
    }

    // Estado: resultados
    return [
      Titulo('Resultados para “$termo”', tamanho: 20),
      const SizedBox(height: 4),
      Text(
        'Toque na receita para ver o preparo.',
        style: const TextStyle(fontSize: 14, color: Cores.textoSuave),
      ),
      const SizedBox(height: 16),
      for (final receita in resultados) CartaoReceita(receita: receita),
      const SizedBox(height: 4),
      OutlinedButton(
        onPressed: _limpar,
        child: const Text('Limpar pesquisa'),
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Pesquisar receitas'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Titulo('Qual receita você procura?', tamanho: 22),
          const SizedBox(height: 16),
          TextField(
            controller: _controller,
            focusNode: _foco,
            // Tecla "pesquisar" do teclado também executa a busca.
            textInputAction: TextInputAction.search,
            onSubmitted: (_) => _pesquisar(),
            // Ao voltar a digitar, a mensagem de erro some.
            onChanged: (_) {
              if (_erroCampo != null) {
                setState(() => _erroCampo = null);
              }
            },
            decoration: InputDecoration(
              labelText: 'Nome da receita',
              hintText: 'Buscar pelo nome',
              prefixIcon: const Icon(Icons.search),
              errorText: _erroCampo,
              border: const OutlineInputBorder(
                borderRadius: BorderRadius.all(Radius.circular(12)),
              ),
            ),
          ),
          const SizedBox(height: 12),
          FilledButton(
            // Desabilitado enquanto carrega: impede cliques repetidos.
            onPressed: _carregando ? null : _pesquisar,
            child: const Text('Pesquisar'),
          ),
          const SizedBox(height: 16),
          ..._conteudo(),
        ],
      ),
    );
  }
}
