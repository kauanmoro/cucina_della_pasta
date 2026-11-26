# Cucina Della Pasta

Aplicativo mobile em Flutter para **descobrir receitas italianas**, pesquisar por
nome, ler ingredientes e modo de preparo e **salvar favoritos**. Os dados vêm da
API pública [DummyJSON Recipes](https://dummyjson.com/docs/recipes) (alguns
textos da API aparecem em inglês, sem tradução).

## Funcionalidades

| Requisito | Como foi atendido |
|---|---|
| RF01 Tela principal | Aba **Explorar** com a identidade do app, campo e botão de pesquisa em destaque e a listagem. A busca inicial das receitas começa na primeira abertura. |
| RF02 Listagem | Cartões com nome e imagem, em lista rolável. Se a imagem faltar, carregar ou falhar, aparece um ícone no lugar. |
| RF03 Pesquisa | Tela própria que consulta `GET /recipes/search?q=`. Espaços nas pontas são removidos, consulta vazia é recusada com mensagem, e há **Limpar pesquisa** e **Ver todas as receitas**. |
| RF04 Detalhes | Ingredientes, passos numerados, tempo, porções, nota, dificuldade e tipo de refeição. Conteúdo longo rola. |
| RF05 Favoritos | Coração em cartões e detalhes, sem duplicatas, e aba **Favoritos** para consultar. |
| RF06 Carregamento | Cartões "esqueleto" e texto "Carregando receitas…". Botões ficam desabilitados ou ignoram cliques enquanto carrega. |
| RF07 Erros | Falha de rede, status diferente de 200 e corpo incompatível têm mensagens claras e botão **Tentar novamente**. |
| RF08 Sem resultados | Três telas distintas: busca sem correspondência, falha de rede e favoritos vazios. |
| RF09 Navegação | Detalhes abrem por cima da tela anterior (`Navigator.push`) e voltam com `pop`, mantendo a consulta e os resultados. |

## Decisões de projeto

- **Conjunto inicial:** receitas com a tag `Italian` (`/recipes/tag/Italian`).
- **Detalhes:** não há nova chamada a `/recipes/{id}`. A listagem e a pesquisa já
  trazem o objeto completo, que é reaproveitado.
- **Consultas concorrentes:** a busca inicial roda uma única vez em `initState`
  (o `build` nunca faz requisição). Na pesquisa, um indicador de carregamento
  bloqueia novos envios e um contador de requisições descarta respostas antigas.
- **Fonte única dos favoritos:** a classe `Favoritos` (`ChangeNotifier`) guarda
  um `Map<id, Receita>` em memória; todas as telas escutam a mesma instância.
- **Campos opcionais:** tempos ausentes nunca viram zero (o total só existe se os
  dois tempos existirem), `rating` é lido como `num` e `mealType` como lista.

## Dependências

- `flutter` (SDK)
- [`http`](https://pub.dev/packages/http): chamadas GET à API
- `cupertino_icons`

SDK: veja o campo `environment` do `pubspec.yaml` (Dart `^3.13.5`).

## Como executar

```bash
flutter pub get
flutter run
```

Para os testes: `flutter test`.

Requer internet. No Android, a permissão `INTERNET` já existe nos modos debug e
profile; para gerar a versão release, adicione ao `AndroidManifest.xml`:

```xml
<uses-permission android:name="android.permission.INTERNET"/>
```

## Estrutura (`lib/`)

```
lib/
├── main.dart              # ponto de entrada
├── CucinaApp.dart         # MaterialApp e tema
├── Tema/
│   └── Cores.dart         # paleta (vinho, massa, creme e ouro)
├── Modelos/
│   └── Receita.dart       # modelo e validação do JSON
├── Servicos/
│   └── ApiReceitas.dart   # chamadas HTTP e tratamento de erros
├── Estado/
│   └── Favoritos.dart     # favoritos em memória (fonte única)
├── Telas/
│   ├── Principal.dart     # barra inferior Explorar / Favoritos
│   ├── Explorar.dart      # tela inicial e listagem
│   ├── Pesquisa.dart      # pesquisa remota
│   ├── DetalhesReceita.dart
│   └── TelaFavoritos.dart
└── Widgets/
    ├── CartaoReceita.dart # cartão usado nas listas
    └── Componentes.dart   # título, imagem, coração, estados de erro/carregamento
```
