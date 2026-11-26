import 'package:cucina_della_pasta/Estado/Favoritos.dart';
import 'package:cucina_della_pasta/Modelos/Receita.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('Receita.fromJson', () {
    test('lê os campos da API', () {
      final receita = Receita.fromJson({
        'id': 1,
        'name': 'Classic Margherita Pizza',
        'ingredients': ['Pizza dough', 'Tomato sauce'],
        'instructions': ['Preheat the oven.', 'Bake.'],
        'prepTimeMinutes': 20,
        'cookTimeMinutes': 15,
        'servings': 4,
        'difficulty': 'Easy',
        'cuisine': 'Italian',
        'rating': 4.6,
        'mealType': ['Dinner'],
        'image': 'https://cdn.dummyjson.com/recipe-images/1.webp',
      });

      expect(receita.id, 1);
      expect(receita.nome, 'Classic Margherita Pizza');
      expect(receita.instrucoes, ['Preheat the oven.', 'Bake.']);
      expect(receita.tempoTotal, 35);
      expect(receita.tempoValor, '35 min');
      expect(receita.dificuldadeTexto, 'Fácil');
      expect(receita.notaTexto, '4,6 / 5');
      expect(receita.porcoesTexto, '4');
      expect(receita.tiposRefeicao, ['Dinner']);
    });

    test('não troca tempo ausente por zero', () {
      final receita = Receita.fromJson({
        'id': 2,
        'name': 'Só preparo',
        'prepTimeMinutes': 10,
      });

      expect(receita.tempoTotal, isNull);
      expect(receita.tempoResumo, '10 min de preparo');
    });

    test('sem nenhum tempo informado', () {
      final receita = Receita.fromJson({'id': 3, 'name': 'Sem tempo'});

      expect(receita.tempoResumo, 'Tempo não informado');
      expect(receita.tempoValor, '—');
    });

    test('aceita rating inteiro e mealType como texto único', () {
      final receita = Receita.fromJson({
        'id': 4,
        'name': 'Teste',
        'rating': 5,
        'mealType': 'Snack',
      });

      expect(receita.notaTexto, '5,0 / 5');
      expect(receita.tiposRefeicao, ['Snack']);
    });

    test('porções inutilizáveis não aparecem', () {
      final receita = Receita.fromJson({
        'id': 5,
        'name': 'Teste',
        'servings': 0,
      });

      expect(receita.porcoesTexto, isNull);
    });

    test('nome ausente recebe texto alternativo', () {
      final receita = Receita.fromJson({'id': 6});

      expect(receita.nome, 'Receita sem nome');
      expect(receita.ingredientes, isEmpty);
      expect(receita.instrucoes, isEmpty);
    });

    test('recusa receita sem id válido', () {
      expect(
        () => Receita.fromJson({'name': 'Sem id'}),
        throwsFormatException,
      );
    });
  });

  group('Favoritos', () {
    const margherita = Receita(
      id: 1,
      nome: 'Margherita',
      ingredientes: [],
      instrucoes: [],
    );
    const carbonara = Receita(
      id: 2,
      nome: 'Carbonara',
      ingredientes: [],
      instrucoes: [],
    );

    test('adiciona e remove sem duplicatas', () {
      final sessao = Favoritos();

      sessao.alternar(margherita);
      sessao.alternar(carbonara);
      expect(sessao.itens.length, 2);
      expect(sessao.contem(1), isTrue);

      // Alternar de novo a mesma receita remove (nunca duplica).
      sessao.alternar(margherita);
      expect(sessao.itens.length, 1);
      expect(sessao.contem(1), isFalse);
    });

    test('avisa quem escuta quando muda', () {
      final sessao = Favoritos();
      var avisos = 0;
      sessao.addListener(() => avisos++);

      sessao.alternar(margherita);
      sessao.alternar(margherita);

      expect(avisos, 2);
    });
  });
}
