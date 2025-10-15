# Components Library Showcase

Uma aplicação Flutter Web interativa para visualizar e testar todos os componentes da biblioteca `components_lib` em tempo real.

## 🎯 Objetivo

Este projeto serve como uma ferramenta de demonstração e teste para desenvolvedores que utilizam a biblioteca `components_lib`. Permite visualizar todos os componentes disponíveis e testar suas propriedades dinamicamente através de uma interface intuitiva.

## ✨ Funcionalidades

### 🔧 Interface Interativa
- **Painel de controles** à esquerda para modificar parâmetros
- **Preview em tempo real** à direita mostrando as mudanças instantaneamente
- **Informações dos parâmetros** atuais em cada showcase
- **Feedback visual** ao interagir com os componentes

### 📱 Componentes Disponíveis

#### 🔘 FBButton Showcase
- ✅ Seleção de tipo (Padrão, Vermelho, Cinza Escuro)
- ✅ Controle de texto
- ✅ Toggle para loading
- ✅ Ajuste de border radius (0-50)
- ✅ Controle de tamanho da fonte (10-30)
- ✅ Seleção de cor do texto
- ✅ Controle de padding horizontal e vertical

#### 📝 FBTextButton Showcase
- ✅ Controle de texto
- ✅ Toggle para mostrar/ocultar ícone
- ✅ Seleção de ícones (10 opções disponíveis)
- ✅ Controle de tamanho da fonte
- ✅ Seleção de cor do texto
- ✅ Controle de padding

#### 📄 FBTextField Showcase
- ✅ Controle de texto de dica
- ✅ Toggle para borda visível
- ✅ Toggle para texto oculto (senha)
- ✅ Toggle para somente leitura
- ✅ Ícones à esquerda e direita (10 opções cada)
- ✅ Preview interativo do campo

#### ✨ Shimmer Showcase
- ✅ Toggle para loading
- ✅ Seleção de tipo de conteúdo (Card, Lista, Texto, Botão)
- ✅ Controle de duração da animação (0.5s - 5s)
- ✅ Preview com diferentes tipos de conteúdo

## 🚀 Como Executar

### Pré-requisitos
- Flutter >= 3.16.0
- Dart >= 3.3.0
- Navegador web moderno

### Instalação

1. **Clone o repositório:**
   ```bash
   git clone https://github.com/seu-usuario/components_showcase.git
   cd components_showcase
   ```

2. **Instale as dependências:**
   ```bash
   flutter pub get
   ```

3. **Execute a aplicação:**
   ```bash
   flutter run -d web-server --web-port 8080
   ```

4. **Acesse no navegador:**
   ```
   http://localhost:8080
   ```

### Executar com Chrome (Recomendado)

```bash
flutter run -d chrome
```

## 🏗️ Estrutura do Projeto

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

## 🎨 Interface

### Navigation Rail
- **FBButton** - Botões com gradiente e loading
- **FBTextButton** - Botões de texto com ícones
- **FBTextField** - Campos de entrada personalizados
- **Shimmer** - Efeito de loading animado

### Layout Responsivo
- **Painel esquerdo**: Controles dinâmicos para cada componente
- **Painel direito**: Preview em tempo real e informações dos parâmetros
- **Design moderno**: Material 3 com tema personalizado

## 🔧 Desenvolvimento

### Adicionando Novos Componentes

1. **Crie o arquivo de showcase:**
   ```dart
   // lib/views/components/novo_componente_showcase.dart
   class NovoComponenteShowcase extends StatefulWidget {
     // Implementação do showcase
   }
   ```

2. **Adicione ao arquivo de exportação:**
   ```dart
   // lib/views/components/components_showcase.dart
   export 'novo_componente_showcase.dart';
   ```

3. **Atualize o main.dart:**
   ```dart
   // Adicione à lista _pages
   const NovoComponenteShowcase(),
   
   // Adicione à lista _pageNames
   'NovoComponente',
   
   // Adicione à lista _pageIcons
   Icons.novo_icone,
   ```

### Estrutura de um Showcase

```dart
class ComponenteShowcase extends StatefulWidget {
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        // Painel de controles (flex: 1)
        Expanded(
          flex: 1,
          child: Container(
            // Controles dinâmicos aqui
          ),
        ),
        
        // Preview do widget (flex: 2)
        Expanded(
          flex: 2,
          child: Container(
            // Preview e informações aqui
          ),
        ),
      ],
    );
  }
}
```

## 📱 Responsividade

A aplicação é totalmente responsiva e funciona bem em:
- **Desktop** (1920x1080+)
- **Tablet** (768x1024)
- **Mobile** (375x667+)

## 🎯 Casos de Uso

### Para Desenvolvedores
- **Teste rápido** de componentes antes da implementação
- **Exploração** de todas as propriedades disponíveis
- **Validação** de comportamentos e estados
- **Documentação visual** dos componentes

### Para Designers
- **Visualização** de diferentes variações dos componentes
- **Teste** de cores, tamanhos e espaçamentos
- **Validação** de consistência visual
- **Apresentação** de componentes para stakeholders

### Para QA
- **Teste** de todos os estados dos componentes
- **Validação** de comportamentos interativos
- **Verificação** de responsividade
- **Documentação** de bugs visuais

## 🚀 Deploy

### GitHub Pages

1. **Configure o build:**
   ```bash
   flutter build web --release
   ```

2. **Configure GitHub Pages** para servir a pasta `build/web/`

### Netlify/Vercel

1. **Configure o build command:**
   ```bash
   flutter build web --release
   ```

2. **Configure o publish directory:** `build/web`

## 🤝 Contribuição

1. Fork o projeto
2. Crie uma branch para sua feature (`git checkout -b feature/nova-feature`)
3. Commit suas mudanças (`git commit -am 'Adiciona nova feature'`)
4. Push para a branch (`git push origin feature/nova-feature`)
5. Abra um Pull Request

## 📄 Licença

Este projeto está sob a licença MIT. Veja o arquivo [LICENSE](LICENSE) para mais detalhes.

## 🔗 Links Relacionados

- [Components Library](https://github.com/seu-usuario/components_lib) - Biblioteca principal
- [Flutter Web](https://flutter.dev/web) - Documentação oficial do Flutter Web
- [Material 3](https://m3.material.io/) - Design system Material 3

## 📞 Suporte

Para dúvidas ou sugestões:
- Abra uma issue no GitHub
- Entre em contato com a equipe de desenvolvimento
- Consulte a documentação da biblioteca principal