import 'dart:convert';

import 'package:cucina_della_pasta/Modelos/Receita.dart';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

enum TipoErro { rede, status, corpo }

// Erro já traduzido para uma mensagem compreensível para quem usa o app.
class ErroApi implements Exception {
  const ErroApi(this.tipo, this.mensagem);

  final TipoErro tipo;
  final String mensagem;

  @override
  String toString() => mensagem;
}

// Acesso à API pública DummyJSON Recipes (https://dummyjson.com/docs/recipes).
class ApiReceitas {
  static const String _base = 'https://dummyjson.com/recipes';

  // Conjunto escolhido para a listagem inicial: receitas com a tag "Italian"
  // (combina com a ideia do app). Para mudar, basta trocar a tag.
  static Future<List<Receita>> listarIniciais() {
    return _buscar(Uri.parse('$_base/tag/Italian'));
  }

  // Pesquisa remota pelo nome: GET /recipes/search?q=termo
  static Future<List<Receita>> pesquisar(String termo) {
    final uri = Uri.parse('$_base/search').replace(
      queryParameters: {'q': termo},
    );
    return _buscar(uri);
  }

  static Future<List<Receita>> _buscar(Uri uri) async {
    final resposta = await _get(uri);

    // Status de erro (404, 500, ...)
    if (resposta.statusCode != 200) {
      throw ErroApi(
        TipoErro.status,
        'O servidor respondeu com um erro (código ${resposta.statusCode}). '
        'Tente novamente em instantes.',
      );
    }
    return _converter(resposta.bodyBytes);
  }

  // Falha de rede: sem internet, DNS, tempo esgotado, certificado...
  static Future<http.Response> _get(Uri uri) async {
    try {
      return await http.get(uri).timeout(const Duration(seconds: 10));
    } catch (erro) {
      // Mostra a causa real no console (aba Run) para facilitar o diagnóstico.
      debugPrint('Falha de rede em $uri: $erro');
      throw const ErroApi(
        TipoErro.rede,
        'Verifique sua conexão e tente novamente.',
      );
    }
  }

  // Corpo incompatível: JSON inválido ou fora do formato esperado.
  // A interface só é atualizada depois que TUDO foi validado.
  static List<Receita> _converter(List<int> bytes) {
    try {
      final dados = jsonDecode(utf8.decode(bytes));
      if (dados is! Map<String, dynamic>) {
        throw const FormatException('Resposta não é um objeto JSON.');
      }
      final lista = dados['recipes'];
      if (lista is! List) {
        throw const FormatException('Campo "recipes" ausente.');
      }
      return lista.map((item) {
        if (item is! Map<String, dynamic>) {
          throw const FormatException('Receita inválida.');
        }
        return Receita.fromJson(item);
      }).toList();
    } catch (_) {
      throw const ErroApi(
        TipoErro.corpo,
        'Recebemos uma resposta inesperada do servidor. Tente novamente.',
      );
    }
  }
}
