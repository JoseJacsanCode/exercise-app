# 💪 Meu Treino — exercise_app

Aplicativo mobile (Flutter) para consultar e acompanhar fichas de treino de academia. A navegação entre os treinos **A**, **B** e **C** é feita por _swipe_ (PageView), com indicador animado e layout limpo em tons claros com destaque verde-limão.

---

## 📱 Sobre

O app exibe uma ficha de treino por página, com o nome do grupo muscular, a quantidade de exercícios, o tempo estimado e uma tabela com **exercícios, séries, repetições e carga**.

| Página | Treino | Grupo muscular | Situação |
| :----: | :----: | :------------- | :------- |
| A | TREINO A | Peito e Tríceps | Layout pronto, tabela sem dados |
| B | TREINO B | Costas e Bíceps | Layout pronto, tabela sem dados |
| C | TREINO C | — | Ainda não implementada (`Placeholder`) |

---

## ✨ Funcionalidades

- Navegação horizontal entre fichas de treino com `PageView`.
- Indicador de páginas animado (`smooth_page_indicator` / `WormEffect`).
- Componentes reutilizáveis: título, subtítulo, _pill_ de identificação e AppBar personalizada.
- Tabela de exercícios por treino com colunas de **Exercícios**, **Séries**, **Reps** e **Carga**.
- Suporte a arraste com mouse, toque e trackpad.
- Tema visual com fundo `#F5F6F4`, destaque `#C6F432` e texto secundário `#5E686D`.

---

## 🛠️ Tecnologias

- [Flutter](https://flutter.dev/) (canal stable)
- [Dart](https://dart.dev/) — SDK `^3.14.0`
- [`material_ui`](https://pub.dev/packages/material_ui) — componentes Material usados no projeto
- [`smooth_page_indicator`](https://pub.dev/packages/smooth_page_indicator) — indicador de páginas
- [`flutter_lints`](https://pub.dev/packages/flutter_lints) — regras de lint

### Dependências (`pubspec.yaml`)

```yaml
environment:
  sdk: ^3.14.0

dependencies:
  flutter:
    sdk: flutter
  material_ui: ^1.1.0
  smooth_page_indicator: ^3.0.0

dev_dependencies:
  flutter_test:
    sdk: flutter
  flutter_lints: ^6.0.0
```

---

## 🗂️ Estrutura do projeto

```text
exercise-app/
├── lib/
│   ├── main.dart                  # Ponto de entrada (MaterialApp)
│   ├── pages/
│   │   ├── a_workout_page.dart    # Tela do treino A
│   │   ├── b_workout_page.dart    # Tela do treino B
│   │   └── c_workout_page.dart    # Tela do treino C (placeholder)
│   ├── tables/
│   │   ├── table_workout_a.dart   # DataTable do treino A
│   │   ├── table_workout_b.dart   # DataTable do treino B
│   │   └── table_workout_c.dart   # DataTable do treino C
│   └── widgets/
│       ├── custom_appbar_widget.dart
│       ├── pill_widget.dart
│       ├── subtitle_widget.dart
│       ├── title_widget.dart
│       └── wrapper_widget.dart    # Scaffold + PageView + indicador
├── android/  ios/  linux/  macos/  web/  windows/
├── analysis_options.yaml
├── pubspec.yaml
└── README.md
```

### Fluxo de navegação

```mermaid
flowchart TD
    M[main.dart] --> W[WrapperWidget]
    W --> P[PageView]
    P --> A[AWorkoutPage]
    P --> B[BWorkoutPage]
    P --> C[CWorkoutPage]
    A --> TA[TableWorkoutA]
    B --> TB[TableWorkoutA]
    C --> PH[Placeholder]
    W --> I[SmoothPageIndicator]
```

> Observação: atualmente a `BWorkoutPage` reutiliza o `TableWorkoutA` (e não o `TableWorkoutB`). A página C ainda exibe um `Placeholder`.

---

## 🚀 Como executar

### Pré-requisitos

- Flutter SDK instalado (compatível com Dart `^3.14.0`)
- Um emulador/dispositivo configurado, ou navegador para execução web

Verifique o ambiente:

```bash
flutter doctor
```

### Passos

```bash
# 1. Clone o repositório
git clone https://github.com/JoseJacsanCode/exercise-app.git
cd exercise-app

# 2. Instale as dependências
flutter pub get

# 3. Execute o app
flutter run
```

Para escolher uma plataforma específica:

```bash
flutter run -d chrome     # Web
flutter run -d linux      # Linux desktop
flutter devices           # lista dispositivos disponíveis
```

## ⚠️ Status e limitações

Este é um projeto em estágio inicial. Itens já mapeados:

- [x] Estrutura base do app e tema visual
- [x] Navegação entre treinos com `PageView` + indicador
- [x] Páginas A e B com layout montado
- [x] Widgets reutilizáveis (título, subtítulo, pill, AppBar)
- [ ] Página C funcional (hoje é um `Placeholder`)
- [ ] Preencher as linhas das tabelas com os exercícios (`rows: []`)
- [ ] Corrigir a página B para usar `TableWorkoutB`
- [ ] Persistência de dados (local ou remota)
- [ ] Registro de cargas por sessão de treino
- [ ] Testes automatizados
- [ ] Responsividade e ajustes de acessibilidade

---

## 🗺️ Roadmap sugerido

1. Popular as tabelas com os exercícios reais de cada treino.
2. Implementar a `CWorkoutPage` seguindo o padrão das páginas A e B.
3. Centralizar os dados dos treinos em modelos (`Workout`, `Exercise`) para evitar duplicação.
4. Adicionar persistência local (ex.: `shared_preferences` ou `sqflite`) para registrar cargas.
5. Criar testes de widget para as páginas e tabelas.
6. Melhorar acessibilidade (semântica, contraste e tamanhos de fonte).

---

## 👤 Autor

**José Jacsan** — [@JoseJacsanCode](https://github.com/JoseJacsanCode)

## Licença

[MIT License](https://github.com/JoseJacsanCode/exercise-app/blob/main/LICENSE)


<p align="center">Feito com Flutter 💙</p>
