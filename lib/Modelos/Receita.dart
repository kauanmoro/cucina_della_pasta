// Modelo de uma receita da API DummyJSON Recipes.
//
// Cuidados pedidos no enunciado:
// - id é obrigatório (identidade estável, usada na seleção e nos favoritos);
// - nome pode faltar -> texto alternativo;
// - ingredientes e instruções podem faltar -> lista vazia (ordem preservada);
// - tempos podem faltar -> NUNCA viram zero; o total só existe com os dois;
// - rating é lido como num (pode vir inteiro ou decimal);
// - mealType é lido como lista (aceita também um texto único).
class Receita {
  const Receita({
    required this.id,
    required this.nome,
    required this.ingredientes,
    required this.instrucoes,
    this.imagem,
    this.tempoPreparo,
    this.tempoCozimento,
    this.porcoes,
    this.nota,
    this.dificuldade,
    this.culinaria,
    this.tiposRefeicao = const [],
  });

  final int id;
  final String nome;
  final List<String> ingredientes;
  final List<String> instrucoes;

  // '?' -> pode ser que a informação não exista na resposta da API
  final String? imagem;
  final num? tempoPreparo;
  final num? tempoCozimento;
  final num? porcoes;
  final num? nota;
  final String? dificuldade;
  final String? culinaria;
  final List<String> tiposRefeicao;

  // Valida e converte o JSON. Lança FormatException se a receita for inválida.
  factory Receita.fromJson(Map<String, dynamic> json) {
    final id = json['id'];
    if (id is! int) {
      throw const FormatException('Receita sem id válido.');
    }
    return Receita(
      id: id,
      nome: _texto(json['name']) ?? 'Receita sem nome',
      ingredientes: _listaDeTextos(json['ingredients']),
      instrucoes: _listaDeTextos(json['instructions']),
      imagem: _texto(json['image']),
      tempoPreparo: _numero(json['prepTimeMinutes']),
      tempoCozimento: _numero(json['cookTimeMinutes']),
      porcoes: _numero(json['servings']),
      nota: _numero(json['rating']),
      dificuldade: _texto(json['difficulty']),
      culinaria: _texto(json['cuisine']),
      tiposRefeicao: _listaDeTextos(json['mealType']),
    );
  }

  // Só soma quando os DOIS tempos foram informados.
  num? get tempoTotal {
    final preparo = tempoPreparo;
    final cozimento = tempoCozimento;
    if (preparo != null && cozimento != null) {
      return preparo + cozimento;
    }
    return null;
  }

  // Valor para o "chip" de tempo (ex.: "35 min"). Sem dado -> "—".
  String get tempoValor {
    final total = tempoTotal;
    if (total != null) return '${_formatar(total)} min';
    final preparo = tempoPreparo;
    if (preparo != null) return '${_formatar(preparo)} min';
    final cozimento = tempoCozimento;
    if (cozimento != null) return '${_formatar(cozimento)} min';
    return '—';
  }

  // Legenda do chip de tempo: deixa claro o que o valor significa.
  String get tempoRotulo {
    if (tempoTotal != null) return 'tempo total';
    if (tempoPreparo != null) return 'preparo';
    if (tempoCozimento != null) return 'cozimento';
    return 'tempo não informado';
  }

  // Texto curto para o cartão da lista.
  String get tempoResumo {
    if (tempoTotal != null) return tempoValor;
    if (tempoPreparo != null || tempoCozimento != null) {
      return '$tempoValor de $tempoRotulo';
    }
    return 'Tempo não informado';
  }

  String? get dificuldadeTexto {
    final valor = dificuldade;
    if (valor == null) return null;
    switch (valor.toLowerCase()) {
      case 'easy':
        return 'Fácil';
      case 'medium':
        return 'Médio';
      case 'hard':
        return 'Difícil';
      default:
        return valor;
    }
  }

  // Ex.: "4,6 / 5". Sem nota -> null (nada é exibido).
  String? get notaTexto {
    final valor = nota;
    if (valor == null) return null;
    return '${valor.toStringAsFixed(1).replaceAll('.', ',')} / 5';
  }

  // Porções só aparecem quando o valor é utilizável (maior que zero).
  String? get porcoesTexto {
    final valor = porcoes;
    if (valor == null || valor <= 0) return null;
    return _formatar(valor);
  }
}

String? _texto(dynamic valor) {
  if (valor is String && valor.trim().isNotEmpty) return valor.trim();
  return null;
}

num? _numero(dynamic valor) {
  if (valor is num) return valor;
  if (valor is String) return num.tryParse(valor);
  return null;
}

List<String> _listaDeTextos(dynamic valor) {
  if (valor is List) {
    return valor
        .map((item) => item.toString().trim())
        .where((item) => item.isNotEmpty)
        .toList();
  }
  if (valor is String && valor.trim().isNotEmpty) return [valor.trim()];
  return [];
}

String _formatar(num valor) {
  if (valor % 1 == 0) return valor.toInt().toString();
  return valor.toStringAsFixed(1).replaceAll('.', ',');
}
