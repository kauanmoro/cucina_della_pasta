import 'package:cucina_della_pasta/Modelos/Receita.dart';
import 'package:flutter/foundation.dart';

// Favoritos mantidos em memória durante a sessão.
// O Map usa o id como chave, então NÃO existem duplicatas.
class Favoritos extends ChangeNotifier {
  final Map<int, Receita> _itens = {};

  List<Receita> get itens => List.unmodifiable(_itens.values);

  bool contem(int id) => _itens.containsKey(id);

  // Adiciona se ainda não é favorita; remove se já é.
  void alternar(Receita receita) {
    if (_itens.containsKey(receita.id)) {
      _itens.remove(receita.id);
    } else {
      _itens[receita.id] = receita;
    }
    // Avisa todas as telas que escutam (cartões, detalhes, aba Favoritos).
    notifyListeners();
  }
}

// ÚNICA fonte de verdade dos favoritos: todas as telas usam esta instância.
final Favoritos favoritos = Favoritos();
