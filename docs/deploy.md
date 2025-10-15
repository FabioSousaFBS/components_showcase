# Guia de Deploy

Este documento explica como fazer deploy da aplicação `components_showcase` em diferentes plataformas.

## GitHub Pages (Recomendado)

### Configuração Automática

O projeto já está configurado para deploy automático no GitHub Pages:

1. **Push para main** - Deploy automático
2. **Acesso**: `https://seu-usuario.github.io/components_showcase/`

### Configuração Manual

1. **Vá para Settings** do repositório
2. **Navegue para Pages**
3. **Selecione "GitHub Actions"** como fonte
4. **O workflow será executado automaticamente**

## Netlify

### Deploy Manual

1. **Build local**:
   ```bash
   flutter build web --release
   ```

2. **Upload da pasta** `build/web/` para Netlify

### Deploy Automático

1. **Conecte o repositório** no Netlify
2. **Configure**:
   - Build command: `flutter build web --release`
   - Publish directory: `build/web`
   - Flutter version: `3.16.0`

## Vercel

### Deploy Manual

1. **Instale Vercel CLI**:
   ```bash
   npm i -g vercel
   ```

2. **Build e deploy**:
   ```bash
   flutter build web --release
   vercel --prod
   ```

### Deploy Automático

1. **Conecte o repositório** no Vercel
2. **Configure**:
   - Build command: `flutter build web --release`
   - Output directory: `build/web`
   - Flutter version: `3.16.0`

## Firebase Hosting

### Configuração

1. **Instale Firebase CLI**:
   ```bash
   npm install -g firebase-tools
   ```

2. **Login**:
   ```bash
   firebase login
   ```

3. **Inicialize projeto**:
   ```bash
   firebase init hosting
   ```

4. **Configure**:
   - Public directory: `build/web`
   - Single-page app: Yes
   - Build command: `flutter build web --release`

### Deploy

```bash
flutter build web --release
firebase deploy
```

## Surge.sh

### Deploy Rápido

1. **Instale Surge**:
   ```bash
   npm install -g surge
   ```

2. **Build e deploy**:
   ```bash
   flutter build web --release
   cd build/web
   surge
   ```

## Configurações Específicas

### Variáveis de Ambiente

Para diferentes ambientes, configure:

```bash
# Desenvolvimento
flutter build web --debug

# Produção
flutter build web --release --dart-define=ENVIRONMENT=production
```

### Customização de URL

Para personalizar a URL base:

```dart
// lib/main.dart
import 'package:flutter/material.dart';

void main() {
  runApp(const ComponentsShowcaseApp());
}

class ComponentsShowcaseApp extends StatelessWidget {
  const ComponentsShowcaseApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Components Library Showcase',
      // Configure base URL se necessário
      // home: const ComponentsShowcaseHome(),
    );
  }
}
```

## Troubleshooting

### Build falha
- Verifique se todas as dependências estão corretas
- Confirme se o Flutter está atualizado
- Verifique os logs de build

### Página não carrega
- Aguarde alguns minutos após deploy
- Verifique se o build foi bem-sucedido
- Confirme se a URL está correta

### Problemas de cache
- Limpe o cache do navegador
- Force refresh (Ctrl+F5)
- Aguarde propagação do CDN

## Monitoramento

### Analytics

Para adicionar analytics:

1. **Google Analytics**:
   ```html
   <!-- web/index.html -->
   <script async src="https://www.googletagmanager.com/gtag/js?id=GA_MEASUREMENT_ID"></script>
   ```

2. **Flutter Analytics**:
   ```dart
   import 'package:firebase_analytics/firebase_analytics.dart';
   ```

### Performance

- **Lighthouse** para auditoria de performance
- **WebPageTest** para análise detalhada
- **Chrome DevTools** para debugging

## Links Úteis

- [Flutter Web](https://flutter.dev/web) - Documentação oficial
- [GitHub Pages](https://pages.github.com/) - Hospedagem gratuita
- [Netlify](https://www.netlify.com/) - Deploy automático
- [Vercel](https://vercel.com/) - Deploy rápido
- [Firebase Hosting](https://firebase.google.com/products/hosting) - Hospedagem do Google
