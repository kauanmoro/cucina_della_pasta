import 'package:cucina_della_pasta/Telas/Explorar.dart';
import 'package:cucina_della_pasta/Telas/TelaFavoritos.dart';
import 'package:flutter/material.dart';

// Tela principal: barra inferior com as abas Explorar e Favoritos.
class Principal extends StatefulWidget {
  const Principal({super.key});

  @override
  State<Principal> createState() => _PrincipalState();
}

class _PrincipalState extends State<Principal> {
  int _aba = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Cucina Della Pasta'),
      ),
      // IndexedStack mantém as duas abas vivas: ao trocar de aba a listagem
      // NÃO é carregada de novo e o contexto continua o mesmo.
      body: IndexedStack(
        index: _aba,
        children: [
          const Explorar(),
          TelaFavoritos(aoExplorar: () => setState(() => _aba = 0)),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _aba,
        onDestinationSelected: (indice) => setState(() => _aba = indice),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.search),
            label: 'Explorar',
          ),
          NavigationDestination(
            icon: Icon(Icons.favorite_border),
            selectedIcon: Icon(Icons.favorite),
            label: 'Favoritos',
          ),
        ],
      ),
    );
  }
}
