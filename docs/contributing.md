# Guia de Contribuição

Este documento explica como contribuir para o projeto `components_showcase`.

## Como Contribuir

### 1. Fork e Clone

```bash
git clone https://github.com/seu-usuario/components_showcase.git
cd components_showcase
```

### 2. Criar Branch

```bash
git checkout -b feature/nova-feature
```

### 3. Desenvolver

- **Siga as convenções** de código
- **Mantenha consistência** com o design existente
- **Teste em diferentes** tamanhos de tela
- **Valide acessibilidade** dos componentes

### 4. Testar

```bash
flutter test
flutter analyze
dart format --set-exit-if-changed .
flutter run -d web-server --web-port 8080
```

### 5. Commit e Push

```bash
git add .
git commit -m "feat: adiciona nova funcionalidade"
git push origin feature/nova-feature
```

### 6. Pull Request

- **Crie um PR** no GitHub
- **Descreva as mudanças** claramente
- **Inclua screenshots** se necessário
- **Aguarde review** da equipe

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
        ├── components_showcase.dart
        ├── fb_button_showcase.dart
        ├── fb_text_button_showcase.dart
        ├── fb_text_field_showcase.dart
        └── shimmer_showcase.dart
```

### Layout Responsivo

- **Painel esquerdo**: Controles (flex: 1)
- **Painel direito**: Preview (flex: 2)
- **Altura mínima**: 600px
- **Largura mínima**: 800px

## Tipos de Contribuição

### 🎨 Melhorias de UI/UX

- **Melhore** a interface existente
- **Adicione** animações suaves
- **Otimize** a responsividade
- **Melhore** a acessibilidade

### 🔧 Novos Showcases

- **Crie** showcase para novos componentes
- **Siga** o padrão existente
- **Adicione** controles dinâmicos
- **Inclua** preview em tempo real

### 📱 Responsividade

- **Teste** em diferentes tamanhos
- **Otimize** para mobile
- **Melhore** experiência em tablet
- **Valide** em desktop

### 🧪 Testes

- **Adicione** testes de widget
- **Teste** interações do usuário
- **Valide** responsividade
- **Crie** testes de integração

## Processo de Review

### Checklist para PRs

- [ ] **Código** segue convenções
- [ ] **Interface** funciona em diferentes tamanhos
- [ ] **Controles** funcionam corretamente
- [ ] **Preview** atualiza em tempo real
- [ ] **Acessibilidade** considerada
- [ ] **Performance** aceitável

### Critérios de Aceitação

- **Funcionalidade** implementada corretamente
- **Interface** responsiva e acessível
- **Controles** intuitivos e funcionais
- **Preview** atualiza instantaneamente
- **Código** limpo e bem documentado

## Ambiente de Desenvolvimento

### Requisitos

- **Flutter** >= 3.16.0
- **Dart** >= 3.3.0
- **Navegador** moderno (Chrome, Firefox, Safari)
- **VS Code** ou **Android Studio**

### Configuração

1. **Clone o repositório**
2. **Execute** `flutter pub get`
3. **Execute** `flutter run -d web-server --web-port 8080`
4. **Acesse** `http://localhost:8080`

### Ferramentas Recomendadas

- **VS Code** com extensões Flutter
- **Chrome DevTools** para debugging
- **Lighthouse** para auditoria
- **Responsive Design Mode** para testes

## Testes de Responsividade

### Breakpoints

- **Mobile**: 375px - 767px
- **Tablet**: 768px - 1023px
- **Desktop**: 1024px+

### Testes Necessários

- **Controles** acessíveis em mobile
- **Preview** visível em todas as telas
- **Navegação** funcional em todos os tamanhos
- **Performance** aceitável em dispositivos móveis

## Acessibilidade

### Checklist

- [ ] **Contraste** adequado de cores
- [ ] **Navegação** por teclado
- [ ] **Screen readers** compatíveis
- [ ] **Foco** visível em elementos
- [ ] **Textos** alternativos para ícones

### Ferramentas

- **Chrome DevTools** Accessibility
- **axe DevTools** para auditoria
- **Screen readers** para teste
- **Keyboard navigation** para validação

## Performance

### Otimizações

- **Lazy loading** de componentes
- **Debounce** em controles
- **Memoização** de widgets pesados
- **Otimização** de imagens

### Métricas

- **First Contentful Paint** < 2s
- **Largest Contentful Paint** < 4s
- **Cumulative Layout Shift** < 0.1
- **First Input Delay** < 100ms

## Comunicação

### Issues

- **Use templates** fornecidos
- **Seja específico** sobre problemas
- **Inclua screenshots** quando necessário
- **Descreva** passos para reproduzir

### Discussões

- **GitHub Discussions** para ideias
- **Issues** para bugs e features
- **Pull Requests** para código
- **Releases** para anúncios

## Código de Conduta

### Valores

- **Respeito** mútuo
- **Colaboração** construtiva
- **Inclusão** de todos
- **Profissionalismo** em comunicações

### Comportamento Esperado

- **Seja respeitoso** com outros contribuidores
- **Seja construtivo** em feedback
- **Seja paciente** com novos contribuidores
- **Seja profissional** em todas as interações

## Reconhecimento

### Contribuidores

- **Mencione** contribuidores em releases
- **Destaque** contribuições significativas
- **Reconheça** esforços da comunidade
- **Celebre** marcos do projeto

## Links Úteis

- [Flutter Web](https://flutter.dev/web) - Documentação oficial
- [Material Design](https://material.io/) - Design system
- [Web Accessibility](https://web.dev/accessibility/) - Guia de acessibilidade
- [Responsive Design](https://web.dev/responsive-web-design-basics/) - Design responsivo
