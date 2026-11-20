import 'package:flutter/material.dart';
import 'package:cucina_della_pasta/Aula04_Navigation';

import 'Lugar.dart';

class Guia extends StatelessWidget {
  const Guia({super.key});

  @override
  Widget build(BuildContext context) {

    const Lugar = Lugar(
        'Jardim Botanico',
        'Tilhas e espaços verdes'
    );


    return Scaffold(
      appBar: AppBar(
          title: const Text("Guia de Locais da Cidade"),
),
  body: Center(
    child: FilledButton(
          child: Text(lugar.nome),
          onPressed: (){
            Navigator.push(PgGuia, MaterialPageRoute(
                builder: (_))
            ),
      ),
  ),
}