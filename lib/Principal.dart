import 'package:cucina_della_pasta/Cardapio.dart';
import 'package:cucina_della_pasta/DetalhesReceita.dart';
import 'package:cucina_della_pasta/Receita.dart';
import 'package:flutter/material.dart';


class Principal extends StatefulWidget {
  const Principal({super.key});

  @override
  State<Principal> createState() => _PrincipalState();
}

class _PrincipalState extends State<Principal> {
  final TextEditingController _controller = TextEditingController();

  String? _erro;

  String? _termoPesquisado;

  final Receita _pratoDoDia = receitasDoCardapio.first;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }


  String _normalizar(String texto) {
    return texto.trim().split(RegExp(r'\s+')).join(' ');
  }

  void _pesquisar() {
    final termo = _normalizar(_controller.text);

    setState(() {
      if (termo.isEmpty) {
        _erro = "Inserisci il nome di una ricetta da cercare. "
            "Esempio: lasagne.";
        _termoPesquisado = null;
      } else {
        _erro = null;
        _termoPesquisado = termo;
      }
    });
  }

  void _abrirCardapio() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const Cardapio()),
    );
  }

  void _abrirPratoDoDia() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => DetalhesReceita(receita: _pratoDoDia),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Cucina Della Pasta'),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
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

              const Text(
                'Cerca ricetta',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: _controller,
                textInputAction: TextInputAction.search,
                onSubmitted: (_) => _pesquisar(),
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

              const Text(
                'Piatto del giorno',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
              Card(
                elevation: 3,
                child: ListTile(
                  leading: Icon(Icons.restaurant, color: Colors.red.shade700),
                  title: Text(_pratoDoDia.nome),
                  subtitle: Text(
                    _pratoDoDia.descricao ?? 'Descrizione non disponibile',
                  ),
                  trailing: Text(
                    _pratoDoDia.preco,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  onTap: _abrirPratoDoDia,
                ),
              ),

              const SizedBox(height: 24),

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

              Center(
                child: ElevatedButton(
                  onPressed: _abrirCardapio,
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