# 💪 Meu Treino — exercise_app

Aplicativo mobile (Flutter) para consultar fichas de treino de academia. As fichas **A**, **B** e **C** ficam em páginas navegáveis por _swipe_ (`PageView`), com indicador animado e um layout limpo em tons claros com destaque verde-limão.

---

## 📱 Sobre

O app exibe uma ficha de treino por página, com o título do treino, a quantidade de exercícios, o tempo estimado e uma tabela com **exercícios, séries, repetições e carga**.

| Página | Treino | Grupo muscular | Exercícios | Duração estimada |
| :----: | :----: | :------------- | :--------: | :--------------: |
| A | TREINO A | Peito e Tríceps | 5 | ~55 min |
| B | TREINO B | Costas e Bíceps | 5 | ~50 min |
| C | TREINO C | Pernas e Ombros | 5 | ~50 min |

### Fichas de treino

<details>
<summary><strong>Treino A — Peito e Tríceps</strong> (5 exercícios, ~55 min)</summary>

| Exercício | Séries | Reps | Carga |
| :-------- | :----: | :--: | ----: |
| Supino reto | 4 | 10 | 40 kg |
| Supino inclinado | 3 | 12 | 30 kg |
| Crucifixo | 3 | 12 | 14 kg |
| Tríceps testa | 3 | 12 | 20 kg |
| Tríceps corda | 3 | 15 | 25 kg |

</details>

<details>
<summary><strong>Treino B — Costas e Bíceps</strong> (5 exercícios, ~50 min)</summary>

| Exercício | Séries | Reps | Carga |
| :-------- | :----: | :--: | ----: |
| Puxada frontal | 4 | 10 | 50 kg |
| Remada curvada | 3 | 12 | 35 kg |
| Remada baixa | 3 | 12 | 45 kg |
| Rosca direita | 3 | 12 | 20 kg |
| Rosca martelo | 3 | 12 | 12 kg |

</details>

<details>
<summary><strong>Treino C — Pernas e Ombros</strong> (5 exercícios, ~50 min)</summary>

| Exercício | Séries | Reps | Carga |
| :-------- | :----: | :--: | ----: |
| Agachamento | 4 | 10 | 60 kg |
| Leg press | 4 | 12 | 120 kg |
| Extensora | 3 | 12 | 40 kg |
| Desenvolvimento | 3 | 12 | 22 kg |
| Elevação lateral | 3 | 15 | 8 kg |

</details>

---

## ✨ Funcionalidades

- Três fichas de treino completas (A, B e C), cada uma com 5 exercícios.
- Navegação horizontal entre as fichas com `PageView`.
- Indicador de páginas animado (`smooth_page_indicator` / `WormEffect`).
- Componentes reutilizáveis: título, subtítulo, _pill_ de identificação e AppBar personalizada.
- Tabela de exercícios com colunas de **Exercícios**, **Séries**, **Reps** e **Carga**.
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
│   │   ├── a_workout_page.dart    # Tela do treino A — Peito e Tríceps
│   │   ├── b_workout_page.dart    # Tela do treino B — Costas e Bíceps
│   │   └── c_workout_page.dart    # Tela do treino C — Pernas e Ombros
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
├── LICENSE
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
    B --> TB[TableWorkoutB]
    C --> TC[TableWorkoutC]
    W --> I[SmoothPageIndicator]
```

As páginas retornam apenas o conteúdo (`Column`) e são montadas dentro do `Scaffold` do `WrapperWidget`, que concentra a AppBar, o fundo, o `PageView` e o indicador.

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

### Análise estática

```bash
flutter analyze
```

O projeto está com **0 issues** no `flutter analyze`. As pastas de plataforma (`android`, `ios`, `web`, `windows`, `macos`, `linux`) são ignoradas pelo analisador, conforme `analysis_options.yaml`.

---

## 👤 Autor

**José Jacsan** — [@JoseJacsanCode](https://github.com/JoseJacsanCode)

Repositório: [github.com/JoseJacsanCode/exercise-app](https://github.com/JoseJacsanCode/exercise-app)

---

## 📄 Licença

Este projeto está licenciado sob a **MIT License**. Consulte o arquivo [LICENSE](https://github.com/JoseJacsanCode/exercise-app/blob/main/LICENSE) para mais detalhes.

---

<p align="center">Feito com Flutter 💙</p>
