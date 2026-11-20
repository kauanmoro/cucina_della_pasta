import 'package:cucina_della_pasta/DetalhesReceita.dart';
import 'package:cucina_della_pasta/Receita.dart';
import 'package:flutter/material.dart';


const List<Receita> receitasDoCardapio = [
  Receita(
    'Spaghetti alla Carbonara',
    'Pasta fresca con uova, pecorino, guanciale croccante e pepe nero.',
    'R\$ 42,90',
  ),
  Receita(
    'Lasagne alla Bolognese',
    'Strati di pasta fresca, ragù di carne e besciamella, gratinate al forno.',
    'R\$ 46,90',
  ),
  Receita(
    'Fettuccine Alfredo',
    'Fettuccine al burro e parmigiano, cremose e delicate.',
    'R\$ 39,90',
  ),
  Receita(
    "Penne all'Arrabbiata",
    'Penne con salsa di pomodoro, aglio e peperoncino piccante.',
    'R\$ 34,90',
  ),
  Receita('Ravioli del giorno', null, 'R\$ 44,90'),
];

class Cardapio extends StatelessWidget {
  const Cardapio({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Menù della Cucina'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          for (final receita in receitasDoCardapio)
            Card(
              elevation: 3,
              child: ListTile(
                leading: Icon(Icons.restaurant, color: Colors.red.shade700),
                title: Text(receita.nome),
                subtitle:
                Text(receita.descricao ?? 'Descrizione non disponibile'),
                trailing: Text(
                  receita.preco,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => DetalhesReceita(receita: receita),
                    ),
                  );
                },
              ),
            ),
        ],
      ),
    );
  }
}