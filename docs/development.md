# Guia de Desenvolvimento

Este documento explica como desenvolver e contribuir para o projeto `components_showcase`.

## Estrutura do Projeto

```
lib/
├── main.dart                           # Aplicação principal
└── views/
    └── components/
        ├── components_showcase.dart     # Arquivo de exportação
        ├── fb_button_showcase.dart     # Showcase do FBButton
        ├── fb_text_button_showcase.dart # Showcase do FBTextButton
        ├── fb_text_field_showcase.dart # Showcase do FBTextField
        └── shimmer_showcase.dart       # Showcase do Shimmer
```

## Convenções de Código

### Nomenclatura

- **Classes**: PascalCase (`FBButtonShowcase`, `FBTextFieldShowcase`)
- **Métodos**: camelCase (`buildShowcase`, `updateParameters`)
- **Variáveis**: camelCase (`texto`, `isLoading`)
- **Arquivos**: snake_case (`fb_button_showcase.dart`)

### Estrutura de Arquivos

```
lib/
├── main.dart
└── views/
    └── components/
        └── [nome_componente]_showcase.dart
```

### Documentação

```dart
/// Showcase para o componente FBButton
/// 
/// Permite visualizar e testar todas as propriedades
/// do componente FBButton em tempo real.
class FBButtonShowcase extends StatefulWidget {
  const FBButtonShowcase({super.key});

  @override
  State<FBButtonShowcase> createState() => _FBButtonShowcaseState();
}
```

## Criando Novos Showcases

### 1. Estrutura Básica

```dart
import 'package:flutter/material.dart';
import 'package:components_lib/components_lib.dart';

/// Showcase para MeuComponente
class MeuComponenteShowcase extends StatefulWidget {
  const MeuComponenteShowcase({super.key});

  @override
  State<MeuComponenteShowcase> createState() => _MeuComponenteShowcaseState();
}

class _MeuComponenteShowcaseState extends State<MeuComponenteShowcase> {
  // Parâmetros do componente
  String _texto = 'Valor padrão';
  bool _opcao = false;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        // Painel de controles
        Expanded(
          flex: 1,
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.grey[50],
              border: const Border(right: BorderSide(color: Colors.grey)),
            ),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Controles do MeuComponente',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 20),
                  
                  // Controles aqui
                  TextField(
                    decoration: const InputDecoration(
                      border: OutlineInputBorder(),
                      hintText: 'Digite o texto',
                    ),
                    onChanged: (value) {
                      setState(() {
                        _texto = value;
                      });
                    },
                  ),
                  
                  CheckboxListTile(
                    title: const Text('Opção'),
                    value: _opcao,
                    onChanged: (value) {
                      setState(() {
                        _opcao = value ?? false;
                      });
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
        
        // Preview do widget
        Expanded(
          flex: 2,
          child: Container(
            padding: const EdgeInsets.all(32),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text(
                  'Preview do MeuComponente',
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 40),
                
                // Preview aqui
                Center(
                  child: MeuComponente(
                    texto: _texto,
                    opcao: _opcao,
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Componente pressionado!')),
                      );
                    },
                  ),
                ),
                
                const SizedBox(height: 40),
                
                // Informações do widget
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.grey[100],
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: Colors.grey[300]!),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Parâmetros Atuais:',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 8),
                      Text('Texto: "$_texto"'),
                      Text('Opção: $_opcao'),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
```

### 2. Adicionando ao Export

```dart
// lib/views/components/components_showcase.dart
export 'meu_componente_showcase.dart';
```

### 3. Atualizando o Main

```dart
// lib/main.dart
class _ComponentsShowcaseHomeState extends State<ComponentsShowcaseHome> {
  int _selectedIndex = 0;

  final List<Widget> _pages = [
    const FBButtonShowcase(),
    const FBTextButtonShowcase(),
    const FBTextFieldShowcase(),
    const ShimmerShowcase(),
    const MeuComponenteShowcase(), // Novo showcase
  ];

  final List<String> _pageNames = [
    'FBButton',
    'FBTextButton',
    'FBTextField',
    'Shimmer',
    'MeuComponente', // Novo nome
  ];

  final List<IconData> _pageIcons = [
    Icons.touch_app,
    Icons.text_fields,
    Icons.input,
    Icons.auto_awesome,
    Icons.widgets, // Novo ícone
  ];

  // ... resto do código
}
```

## Padrões de Design

### 1. Layout Responsivo

```dart
class ResponsiveShowcase extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth < 768) {
          return _buildMobileLayout();
        } else {
          return _buildDesktopLayout();
        }
      },
    );
  }

  Widget _buildMobileLayout() {
    return Column(
      children: [
        _buildControls(),
        _buildPreview(),
      ],
    );
  }

  Widget _buildDesktopLayout() {
    return Row(
      children: [
        Expanded(flex: 1, child: _buildControls()),
        Expanded(flex: 2, child: _buildPreview()),
      ],
    );
  }
}
```

### 2. Controles Dinâmicos

```dart
class DynamicControls extends StatelessWidget {
  final String label;
  final Widget control;

  const DynamicControls({
    super.key,
    required this.label,
    required this.control,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 8),
        control,
      ],
    );
  }
}

// Uso
DynamicControls(
  label: 'Texto:',
  control: TextField(
    onChanged: (value) => setState(() => _texto = value),
  ),
)
```

### 3. Preview em Tempo Real

```dart
class RealtimePreview extends StatelessWidget {
  final Widget child;
  final Map<String, dynamic> parameters;

  const RealtimePreview({
    super.key,
    required this.child,
    required this.parameters,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Preview do componente
        Center(child: child),
        
        const SizedBox(height: 40),
        
        // Informações dos parâmetros
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.grey[100],
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: Colors.grey[300]!),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Parâmetros Atuais:',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              ...parameters.entries.map(
                (entry) => Text('${entry.key}: ${entry.value}'),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
```

## Testes

### 1. Testes de Widget

```dart
// test/views/components/fb_button_showcase_test.dart
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:components_showcase/views/components/components_showcase.dart';

void main() {
  testWidgets('FBButtonShowcase renders correctly', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: FBButtonShowcase(),
        ),
      ),
    );

    expect(find.text('Controles do FBButton'), findsOneWidget);
    expect(find.text('Preview do FBButton'), findsOneWidget);
  });

  testWidgets('FBButtonShowcase updates preview when text changes', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: FBButtonShowcase(),
        ),
      ),
    );

    // Encontrar o campo de texto
    final textField = find.byType(TextField);
    expect(textField, findsOneWidget);

    // Digitar novo texto
    await tester.enterText(textField, 'Novo Texto');
    await tester.pump();

    // Verificar se o preview foi atualizado
    expect(find.text('Novo Texto'), findsOneWidget);
  });
}
```

### 2. Testes de Integração

```dart
// integration_test/showcase_test.dart
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:components_showcase/main.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  group('Showcase Integration Tests', () {
    testWidgets('full showcase test', (tester) async {
      await tester.pumpWidget(ComponentsShowcaseApp());
      
      // Teste de navegação
      expect(find.text('FBButton'), findsOneWidget);
      
      await tester.tap(find.text('FBButton'));
      await tester.pump();
      
      // Teste de controles
      expect(find.text('Controles do FBButton'), findsOneWidget);
      
      // Teste de preview
      expect(find.text('Preview do FBButton'), findsOneWidget);
    });
  });
}
```

## Performance

### 1. Otimizações

```dart
class OptimizedShowcase extends StatefulWidget {
  @override
  _OptimizedShowcaseState createState() => _OptimizedShowcaseState();
}

class _OptimizedShowcaseState extends State<OptimizedShowcase> {
  // Use const quando possível
  static const List<String> _options = ['Opção 1', 'Opção 2', 'Opção 3'];
  
  // Memoize widgets pesados
  late final Widget _memoizedPreview;

  @override
  void initState() {
    super.initState();
    _memoizedPreview = _buildPreview();
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        _buildControls(),
        _memoizedPreview,
      ],
    );
  }
}
```

### 2. Debounce em Controles

```dart
class DebouncedTextField extends StatefulWidget {
  final String initialValue;
  final ValueChanged<String> onChanged;
  final Duration delay;

  const DebouncedTextField({
    super.key,
    required this.initialValue,
    required this.onChanged,
    this.delay = const Duration(milliseconds: 500),
  });

  @override
  _DebouncedTextFieldState createState() => _DebouncedTextFieldState();
}

class _DebouncedTextFieldState extends State<DebouncedTextField> {
  late TextEditingController _controller;
  Timer? _debounceTimer;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.initialValue);
  }

  @override
  void dispose() {
    _controller.dispose();
    _debounceTimer?.cancel();
    super.dispose();
  }

  void _onTextChanged(String value) {
    _debounceTimer?.cancel();
    _debounceTimer = Timer(widget.delay, () {
      widget.onChanged(value);
    });
  }

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: _controller,
      onChanged: _onTextChanged,
    );
  }
}
```

## Debugging

### 1. Logs de Debug

```dart
import 'package:flutter/foundation.dart';

class DebugShowcase extends StatefulWidget {
  @override
  _DebugShowcaseState createState() => _DebugShowcaseState();
}

class _DebugShowcaseState extends State<DebugShowcase> {
  @override
  Widget build(BuildContext context) {
    if (kDebugMode) {
      print('DebugShowcase build called');
    }
    
    return Container();
  }
}
```

### 2. Breakpoints

```dart
class DebuggableShowcase extends StatefulWidget {
  @override
  _DebuggableShowcaseState createState() => _DebuggableShowcaseState();
}

class _DebuggableShowcaseState extends State<DebuggableShowcase> {
  @override
  Widget build(BuildContext context) {
    // Adicione breakpoints aqui
    debugPrint('Building DebuggableShowcase');
    
    return Container();
  }
}
```

## Deploy

### 1. Build de Produção

```bash
flutter build web --release
```

### 2. Deploy Automático

O projeto está configurado para deploy automático no GitHub Pages através do GitHub Actions.

### 3. Deploy Manual

```bash
# Build
flutter build web --release

# Upload da pasta build/web/ para seu servidor
```

## Ferramentas

### 1. VS Code

- **Flutter** extension
- **Dart** extension
- **GitLens** para Git
- **Bracket Pair Colorizer** para código

### 2. Chrome DevTools

- **Elements** para inspecionar DOM
- **Console** para logs
- **Network** para requisições
- **Performance** para profiling

### 3. Comandos Úteis

```bash
# Análise de código
flutter analyze

# Formatação
dart format .

# Testes
flutter test

# Build
flutter build web --release

# Limpeza
flutter clean
```

## Suporte

Para dúvidas ou problemas:

- **GitHub Issues**: [Reportar bugs](https://github.com/seu-usuario/components_showcase/issues)
- **GitHub Discussions**: [Discussões](https://github.com/seu-usuario/components_showcase/discussions)
- **Email**: suporte@exemplo.com
