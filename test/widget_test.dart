import 'package:flutter_test/flutter_test.dart';

import 'package:cucina_della_pasta/CucinaApp.dart';

void main() {
  testWidgets('Mostra o campo de pesquisa e o botão', (tester) async {
    await tester.pumpWidget(const CucinaApp());

    expect(find.text('Nome della ricetta'), findsOneWidget);
    expect(find.text('Cerca'), findsWidgets);
  });
}