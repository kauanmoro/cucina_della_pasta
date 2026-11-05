import 'package:flutter/material.dart';

// Ponto de entrada do app: o Flutter sempre começa executando a função main().
void main() {
  runApp(const CucinaApp());
}

// Widget raiz do aplicativo. "Stateless" = não guarda estado que muda.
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
      ),
      home: const HomePage(),
    );
  }
}

// Página principal.
// É "Stateful": precisa guardar o que muda na tela
// (a mensagem de erro e o termo pesquisado).
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  // Controla o texto digitado no campo de pesquisa.
  final TextEditingController _controller = TextEditingController();

  // Mensagem de erro (null = sem erro).
  String? _erro;

  // Último termo válido pesquisado (null = nenhuma pesquisa válida).
  String? _termoPesquisado;

  @override
  void dispose() {
    // Libera o controller quando a tela é destruída.
    _controller.dispose();
    super.dispose();
  }

  // Remove espaços do começo/fim e reduz espaços repetidos no meio.
  // Ex.: "   lasagne    alla   bolognese  " -> "lasagne alla bolognese"
  String _normalizar(String texto) {
    return texto.trim().split(RegExp(r'\s+')).join(' ');
  }

  // Ação de pesquisa: valida a entrada e atualiza a tela.
  void _pesquisar() {
    final termo = _normalizar(_controller.text);

    // setState avisa o Flutter que algo mudou e a tela precisa ser refeita.
    setState(() {
      if (termo.isEmpty) {
        // Consulta inválida: mostra o erro e NÃO inicia pesquisa.
        _erro = "Inserisci il nome di una ricetta da cercare. "
            "Esempio: lasagne.";
        _termoPesquisado = null;
      } else {
        // Consulta válida: limpa o erro e guarda o termo.
        _erro = null;
        _termoPesquisado = termo;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // AppBar: barra superior
      appBar: AppBar(
        title: const Text('Cucina Della Pasta'),
        centerTitle: true,
        backgroundColor: Colors.red.shade700,
        foregroundColor: Colors.white,
      ),
      // SingleChildScrollView permite rolar a tela se o conteúdo for grande.
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          // Column: organiza os filhos na vertical.
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ---------- Cabeçalho / boas-vindas ----------
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.red.shade50,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  children: [
                    Icon(Icons.ramen_dining,
                        size: 64, color: Colors.red.shade700),
                    const SizedBox(height: 12),
                    const Text(
                      'Benvenuti alla Cucina Della Pasta',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Paste artigianali preparate con tradizione italiana.',
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 16),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 24),

              // ---------- Pesquisa de receitas ----------
              const Text(
                'Cerca ricetta',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: _controller,
                // Tecla "pesquisar" do teclado também executa a busca.
                textInputAction: TextInputAction.search,
                onSubmitted: (_) => _pesquisar(),
                // Ao voltar a digitar, a mensagem de erro some.
                onChanged: (_) {
                  if (_erro != null) {
                    setState(() => _erro = null);
                  }
                },
                decoration: InputDecoration(
                  labelText: 'Nome della ricetta',
                  hintText: 'Es.: Lasagne alla bolognese',
                  prefixIcon: const Icon(Icons.search),
                  border: const OutlineInputBorder(),
                  // Se _erro for null, nada é exibido.
                  errorText: _erro,
                ),
              ),
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                child: FilledButton.icon(
                  onPressed: _pesquisar,
                  icon: const Icon(Icons.search),
                  label: const Text('Cerca'),
                ),
              ),

              // Só aparece quando existe um termo válido.
              if (_termoPesquisado != null) ...[
                const SizedBox(height: 16),
                Card(
                  elevation: 3,
                  child: ListTile(
                    leading:
                    Icon(Icons.check_circle, color: Colors.green.shade700),
                    title: Text('Hai cercato: "$_termoPesquisado"'),
                    subtitle: const Text(
                      'Risultati provvisori: le ricette vere saranno '
                          'aggiunte presto. Modifica il testo qui sopra per '
                          'cercare di nuovo.',
                    ),
                  ),
                ),
              ],

              const SizedBox(height: 24),

              // ---------- Categorias (Row = linha horizontal) ----------
              const Text(
                'Menù',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
              const Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _Categoria(icone: Icons.ramen_dining, nome: 'Paste'),
                  _Categoria(icone: Icons.soup_kitchen, nome: 'Salse'),
                  _Categoria(icone: Icons.icecream, nome: 'Dolci'),
                  _Categoria(icone: Icons.wine_bar, nome: 'Bevande'),
                ],
              ),

              const SizedBox(height: 24),

              // ---------- Destaque ----------
              const Text(
                'Piatto del giorno',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
              Card(
                elevation: 3,
                child: ListTile(
                  leading: Icon(Icons.restaurant, color: Colors.red.shade700),
                  title: const Text('Spaghetti alla Carbonara'),
                  subtitle: const Text(
                    'Pasta fresca con uova, pecorino, guanciale croccante '
                        'e pepe nero.',
                  ),
                  trailing: const Text(
                    'R\$ 42,90',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
              ),

              const SizedBox(height: 24),

              // ---------- Sobre ----------
              const Text(
                'La nostra storia',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              const Text(
                "La Cucina Della Pasta nasce dall'amore per la cucina "
                    'italiana. Ogni pasta viene preparata ogni giorno, con '
                    'ingredienti selezionati e ricette tramandate di '
                    'generazione in generazione.',
                style: TextStyle(fontSize: 16),
              ),

              const SizedBox(height: 24),

              // ---------- Botão ----------
              Center(
                child: ElevatedButton(
                  onPressed: () {
                    // Ainda sem ação: será usado nas próximas partes.
                  },
                  child: const Text('Vedi il menù completo'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// Widget pequeno e reutilizável: um ícone com um texto embaixo.
// O "_" no começo do nome deixa a classe privada a este arquivo.
class _Categoria extends StatelessWidget {
  final IconData icone;
  final String nome;

  const _Categoria({required this.icone, required this.nome});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CircleAvatar(
          radius: 28,
          backgroundColor: Colors.red.shade100,
          child: Icon(icone, color: Colors.red.shade700),
        ),
        const SizedBox(height: 6),
        Text(nome, style: const TextStyle(fontSize: 12)),
      ],
    );
  }
}