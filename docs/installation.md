# Guia de Instalação

Este documento explica como instalar e executar o projeto `components_showcase` localmente.

## Pré-requisitos

- **Flutter** >= 3.16.0
- **Dart** >= 3.3.0
- **Navegador** moderno (Chrome, Firefox, Safari)
- **Git** para controle de versão

## Instalação

### 1. Clone o repositório

```bash
git clone https://github.com/seu-usuario/components_showcase.git
cd components_showcase
```

### 2. Instale as dependências

```bash
flutter pub get
```

### 3. Execute a aplicação

```bash
flutter run -d web-server --web-port 8080
```

### 4. Acesse no navegador

```
http://localhost:8080
```

## Configuração

### Variáveis de Ambiente

Para diferentes ambientes:

```bash
# Desenvolvimento
flutter run -d web-server --web-port 8080

# Produção
flutter run -d web-server --web-port 8080 --release
```

### Configuração do Editor

#### VS Code

1. **Instale** a extensão Flutter
2. **Configure** o SDK do Flutter
3. **Execute** `Ctrl+Shift+P` > "Flutter: Select Device"
4. **Escolha** "Chrome" ou "Web Server"

#### Android Studio

1. **Instale** o plugin Flutter
2. **Configure** o SDK do Flutter
3. **Execute** o projeto normalmente
4. **Escolha** "Chrome" como dispositivo

## Desenvolvimento

### Estrutura do Projeto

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

### Adicionando Novos Componentes

1. **Crie** o arquivo de showcase
2. **Adicione** ao arquivo de exportação
3. **Atualize** o main.dart
4. **Teste** a funcionalidade

### Hot Reload

O Flutter Web suporta hot reload:

```bash
# Execute com hot reload
flutter run -d web-server --web-port 8080

# Pressione 'r' para hot reload
# Pressione 'R' para hot restart
```

## Testes

### Testes Unitários

```bash
flutter test
```

### Testes de Widget

```bash
flutter test test/widget_test.dart
```

### Análise de Código

```bash
flutter analyze
```

### Formatação

```bash
dart format .
```

## Build

### Build de Desenvolvimento

```bash
flutter build web --debug
```

### Build de Produção

```bash
flutter build web --release
```

### Build com Análise

```bash
flutter build web --release --analyze
```

## Deploy

### GitHub Pages

O projeto está configurado para deploy automático:

1. **Push** para a branch `main`
2. **GitHub Actions** executa o build
3. **Deploy** automático para GitHub Pages

### Deploy Manual

```bash
# Build
flutter build web --release

# Upload da pasta build/web/ para seu servidor
```

## Troubleshooting

### Erro de dependências

```bash
flutter clean
flutter pub get
```

### Erro de build

```bash
flutter doctor
flutter upgrade
```

### Erro de execução

```bash
# Verifique se o Flutter está configurado
flutter doctor

# Verifique se o Chrome está disponível
flutter devices
```

### Problemas de performance

```bash
# Execute em modo release
flutter run -d web-server --web-port 8080 --release

# Use Chrome DevTools para profiling
```

## Configuração Avançada

### Proxy

Para usar com proxy:

```bash
flutter run -d web-server --web-port 8080 --web-hostname 0.0.0.0
```

### HTTPS

Para usar HTTPS:

```bash
flutter run -d web-server --web-port 8080 --web-tls-cert-path cert.pem --web-tls-cert-key-path key.pem
```

### Customização de Porta

```bash
flutter run -d web-server --web-port 3000
```

## Suporte

### Documentação

- [README.md](README.md) - Documentação principal
- [Guia de Deploy](docs/deploy.md) - Deploy em diferentes plataformas
- [Guia de Contribuição](docs/contributing.md) - Como contribuir

### Comunidade

- [GitHub Issues](https://github.com/seu-usuario/components_showcase/issues) - Reportar bugs
- [GitHub Discussions](https://github.com/seu-usuario/components_showcase/discussions) - Discussões
- [Pull Requests](https://github.com/seu-usuario/components_showcase/pulls) - Contribuições

### Contato

- **Email**: suporte@exemplo.com
- **GitHub**: [@seu-usuario](https://github.com/seu-usuario)
- **Twitter**: [@seu-usuario](https://twitter.com/seu-usuario)

## Licença

Este projeto está sob a licença MIT. Veja o arquivo [LICENSE](LICENSE) para mais detalhes.

## Changelog

### v1.0.0 (2024-10-14)

#### Adicionado
- Interface interativa para visualizar componentes
- Showcase do FBButton com controles dinâmicos
- Showcase do FBTextButton com seleção de ícones
- Showcase do FBTextField com validações
- Showcase do Shimmer com diferentes tipos de conteúdo
- Preview em tempo real de todas as mudanças
- Layout responsivo para diferentes tamanhos de tela
- Documentação completa

#### Melhorado
- Performance da aplicação web
- Acessibilidade dos controles
- Responsividade em dispositivos móveis
- Experiência do usuário

#### Corrigido
- Bugs de layout em diferentes resoluções
- Problemas de acessibilidade
- Erros de validação de entrada
