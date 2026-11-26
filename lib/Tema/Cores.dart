import 'package:flutter/material.dart';

// Identidade visual do Cucina Della Pasta: "vinho Chianti + massa fresca".
// Todas as cores do app ficam aqui; para mudar a paleta, é só editar este arquivo.
class Cores {
  static const Color vinho = Color(0xFF7A1F3D); // cor principal (barras, botões)
  static const Color vinhoClaro = Color(0xFFF4E4E8); // fundos suaves de ícones
  static const Color vinhoSuave = Color(0xFFC48A9B); // ícones de apoio
  static const Color massa = Color(0xFFF1E2C6); // massa fresca (chips, imagens)
  static const Color creme = Color(0xFFFBF6EC); // fundo das telas
  static const Color ouro = Color(0xFFC8921B); // estrela da nota
  static const Color texto = Color(0xFF2B1B17); // texto principal
  static const Color textoSuave = Color(0xFF6B5A52); // texto secundário

  // Formato dos cartões: cantos arredondados e borda cor de massa.
  static const RoundedRectangleBorder formaCartao = RoundedRectangleBorder(
    borderRadius: BorderRadius.all(Radius.circular(16)),
    side: BorderSide(color: massa),
  );
}
