# Configuração para GitHub Pages

Este projeto está configurado para ser automaticamente publicado no GitHub Pages através do GitHub Actions.

## Configuração Automática

O arquivo `.github/workflows/ci.yml` está configurado para:

1. **Executar testes** em cada push e pull request
2. **Fazer build** da aplicação web quando os testes passam
3. **Publicar automaticamente** no GitHub Pages quando há push na branch `main`

## Configuração Manual (se necessário)

Se você precisar configurar manualmente:

1. **Vá para Settings** do repositório no GitHub
2. **Navegue para Pages** na sidebar
3. **Selecione "GitHub Actions"** como fonte
4. **O workflow será executado automaticamente**

## Acesso à Aplicação

Após a configuração, a aplicação estará disponível em:
```
https://seu-usuario.github.io/components_showcase/
```

## Build Local

Para testar o build localmente:

```bash
flutter build web --release
```

Os arquivos estarão na pasta `build/web/` e podem ser servidos por qualquer servidor web estático.

## Personalização

Para personalizar a URL ou configurações:

1. **Modifique o workflow** `.github/workflows/ci.yml`
2. **Ajuste as configurações** conforme necessário
3. **Commit e push** as mudanças

## Troubleshooting

### Build falha
- Verifique se todos os testes passam
- Confirme se as dependências estão corretas
- Verifique os logs do GitHub Actions

### Página não carrega
- Aguarde alguns minutos após o push
- Verifique se o GitHub Pages está habilitado
- Confirme se o workflow foi executado com sucesso

### Problemas de cache
- Limpe o cache do navegador
- Force refresh (Ctrl+F5)
- Aguarde alguns minutos para propagação
