# Guia de Uso

Este documento explica como usar a aplicação `components_showcase` para visualizar e testar componentes.

## Interface Principal

### Navigation Rail

A aplicação possui uma barra de navegação lateral com os seguintes componentes:

- **🔘 FBButton** - Botões com gradiente e loading
- **📝 FBTextButton** - Botões de texto com ícones
- **📄 FBTextField** - Campos de entrada personalizados
- **✨ Shimmer** - Efeito de loading animado

### Layout

- **Painel Esquerdo**: Controles dinâmicos para modificar parâmetros
- **Painel Direito**: Preview em tempo real e informações dos parâmetros

## Como Usar

### 1. Navegação

Clique em qualquer item do Navigation Rail para acessar o showcase do componente.

### 2. Modificação de Parâmetros

No painel esquerdo, você pode:

- **Alterar valores** usando sliders, dropdowns e campos de texto
- **Ativar/desativar** opções com checkboxes
- **Selecionar** cores, ícones e tipos
- **Ajustar** tamanhos e espaçamentos

### 3. Preview em Tempo Real

No painel direito, você verá:

- **Componente atualizado** instantaneamente
- **Informações dos parâmetros** atuais
- **Feedback visual** ao interagir

## Showcases Disponíveis

### 🔘 FBButton Showcase

#### Controles Disponíveis

- **Tipo do Botão**: Padrão, Vermelho, Cinza Escuro
- **Texto**: Campo de entrada para o texto do botão
- **Loading**: Checkbox para mostrar/ocultar loading
- **Border Radius**: Slider de 0 a 50
- **Font Size**: Slider de 10 a 30
- **Cor do Texto**: Dropdown com cores predefinidas
- **Padding Horizontal**: Slider de 0 a 50
- **Padding Vertical**: Slider de 0 a 50

#### Como Usar

1. **Selecione** o tipo de botão desejado
2. **Digite** o texto no campo
3. **Ajuste** os parâmetros visuais
4. **Observe** as mudanças no preview
5. **Clique** no botão para testar a interação

### 📝 FBTextButton Showcase

#### Controles Disponíveis

- **Texto**: Campo de entrada para o texto
- **Ícone**: Checkbox para mostrar/ocultar ícone
- **Seleção de Ícone**: Dropdown com 10 opções
- **Font Size**: Slider de 10 a 30
- **Cor do Texto**: Dropdown com cores
- **Padding Horizontal**: Slider de 0 a 50
- **Padding Vertical**: Slider de 0 a 50

#### Como Usar

1. **Digite** o texto desejado
2. **Ative** o ícone se necessário
3. **Selecione** o ícone apropriado
4. **Ajuste** a cor e tamanho
5. **Teste** a interação clicando

### 📄 FBTextField Showcase

#### Controles Disponíveis

- **Texto de Dica**: Campo para o placeholder
- **Borda Visível**: Checkbox para mostrar/ocultar borda
- **Texto Oculto**: Checkbox para campo de senha
- **Somente Leitura**: Checkbox para modo read-only
- **Ícone à Esquerda**: Checkbox e seleção de ícone
- **Ícone à Direita**: Checkbox e seleção de ícone

#### Como Usar

1. **Digite** o texto de dica
2. **Configure** as opções de visualização
3. **Adicione** ícones se necessário
4. **Teste** a interação tocando no campo
5. **Observe** o comportamento em diferentes modos

### ✨ Shimmer Showcase

#### Controles Disponíveis

- **Loading**: Checkbox para ativar/desativar shimmer
- **Tipo de Conteúdo**: Card, Lista, Texto, Botão
- **Duração**: Slider de 0.5s a 5s

#### Como Usar

1. **Ative** o loading para ver o shimmer
2. **Selecione** o tipo de conteúdo
3. **Ajuste** a duração da animação
4. **Observe** o efeito em diferentes conteúdos
5. **Desative** para ver o conteúdo normal

## Dicas de Uso

### 1. Teste Responsividade

- **Redimensione** a janela do navegador
- **Observe** como os componentes se adaptam
- **Teste** em diferentes tamanhos de tela

### 2. Explore Combinações

- **Experimente** diferentes combinações de parâmetros
- **Teste** casos extremos (valores mínimos/máximos)
- **Observe** como os componentes se comportam

### 3. Valide Acessibilidade

- **Navegue** usando apenas o teclado
- **Verifique** se os controles são acessíveis
- **Teste** com screen readers se disponível

### 4. Performance

- **Observe** a responsividade** das mudanças
- **Teste** com muitos parâmetros alterados
- **Verifique** se não há travamentos

## Casos de Uso

### Para Desenvolvedores

- **Teste rápido** de componentes antes da implementação
- **Exploração** de todas as propriedades disponíveis
- **Validação** de comportamentos e estados
- **Documentação visual** dos componentes

### Para Designers

- **Visualização** de diferentes variações
- **Teste** de cores, tamanhos e espaçamentos
- **Validação** de consistência visual
- **Apresentação** para stakeholders

### Para QA

- **Teste** de todos os estados dos componentes
- **Validação** de comportamentos interativos
- **Verificação** de responsividade
- **Documentação** de bugs visuais

## Troubleshooting

### Problemas Comuns

1. **Controles não respondem**
   - Verifique se o JavaScript está habilitado
   - Recarregue a página
   - Verifique o console do navegador

2. **Preview não atualiza**
   - Aguarde alguns segundos
   - Verifique se há erros no console
   - Recarregue a página

3. **Layout quebrado**
   - Verifique a largura da janela
   - Use zoom 100% no navegador
   - Teste em outro navegador

### Soluções

```bash
# Se a aplicação não carregar
flutter clean
flutter pub get
flutter run -d web-server --web-port 8080
```

## Atalhos de Teclado

- **Tab**: Navegar entre controles
- **Enter**: Ativar botões e campos
- **Espaço**: Ativar checkboxes
- **Setas**: Navegar em dropdowns
- **Esc**: Fechar dropdowns

## Suporte

Para dúvidas ou problemas:

- **GitHub Issues**: [Reportar bugs](https://github.com/seu-usuario/components_showcase/issues)
- **GitHub Discussions**: [Discussões](https://github.com/seu-usuario/components_showcase/discussions)
- **Email**: suporte@exemplo.com

## Feedback

Sua opinião é importante! Contribua com:

- **Sugestões** de melhorias
- **Reporte** de bugs
- **Ideias** para novos recursos
- **Feedback** sobre a experiência
