# 🚀 GUIA PRÁTICO: Criando o FreshMart no Visual Studio Code

## 📋 PREPARAÇÃO DO AMBIENTE

### 1. Verificar se Flutter está instalado
```bash
flutter --version
flutter doctor
```

**Se não tiver Flutter instalado:**
- Windows: Baixe de https://flutter.dev/docs/get-started/install/windows
- macOS: `brew install flutter` ou baixe do site oficial
- Linux: Baixe do site oficial

### 2. Configurar VS Code
```bash
# Instalar extensões essenciais
# Pressione Ctrl+Shift+X no VS Code e instale:
# - Flutter
# - Dart
# - Material Icon Theme
```

## 🎯 CRIAÇÃO DO PROJETO PASSO A PASSO

### Passo 1: Criar o projeto
```bash
# Abrir terminal (Ctrl+`)
flutter create freshmart
cd freshmart
code .
```

### Passo 2: Configurar pubspec.yaml
Substitua o conteúdo do arquivo `pubspec.yaml`:

```yaml
name: freshmart
description: Supermercado digital moderno e funcional
publish_to: 'none'
version: 1.0.0+1

environment:
  sdk: '>=3.0.0 <4.0.0'

dependencies:
  flutter:
    sdk: flutter
  provider: ^6.1.2
  shared_preferences: ^2.3.2
  google_fonts: ^6.1.0
  cupertino_icons: ^1.0.0
  uuid: ^3.0.7
  http: ^1.0.0

dev_dependencies:
  flutter_test:
    sdk: flutter
  flutter_lints: ^2.0.0

flutter:
  uses-material-design: true
```

### Passo 3: Instalar dependências
```bash
flutter pub get
```

### Passo 4: Criar estrutura de pastas
```bash
# Criar pastas necessárias
mkdir lib/models
mkdir lib/services
mkdir lib/pages
mkdir lib/widgets
```

## 📁 ORDEM DE IMPLEMENTAÇÃO DOS ARQUIVOS

### Arquivo 1: lib/theme.dart
```dart
// Conteúdo do tema com cores do supermercado
// (Será fornecido na implementação)
```

### Arquivo 2: lib/models/product.dart
```dart
// Modelo de dados para produtos
// (Será fornecido na implementação)
```

### Arquivo 3: lib/models/cart_item.dart
```dart
// Modelo para itens do carrinho
// (Será fornecido na implementação)
```

### Arquivo 4: lib/models/order.dart
```dart
// Modelo para pedidos
// (Será fornecido na implementação)
```

### Arquivo 5: lib/services/data_service.dart
```dart
// Serviço de dados e persistência
// (Será fornecido na implementação)
```

### Arquivo 6: lib/services/cart_service.dart
```dart
// Serviço do carrinho com Provider
// (Será fornecido na implementação)
```

### Arquivo 7: lib/widgets/product_card.dart
```dart
// Card reutilizável para produtos
// (Será fornecido na implementação)
```

### Arquivo 8: lib/widgets/category_card.dart
```dart
// Card reutilizável para categorias
// (Será fornecido na implementação)
```

### Arquivo 9: lib/pages/home_page.dart
```dart
// Página inicial
// (Será fornecido na implementação)
```

### Arquivo 10: lib/pages/products_page.dart
```dart
// Página de produtos
// (Será fornecido na implementação)
```

### Arquivo 11: lib/pages/cart_page.dart
```dart
// Página do carrinho
// (Será fornecido na implementação)
```

### Arquivo 12: lib/pages/admin_page.dart
```dart
// Página administrativa
// (Será fornecido na implementação)
```

### Arquivo 13: lib/main.dart
```dart
// Arquivo principal da aplicação
// (Será fornecido na implementação)
```

## 🧪 TESTANDO O PROJETO

### Verificar erros de compilação:
```bash
flutter analyze
```

### Executar o aplicativo:
```bash
# Para Android
flutter run

# Para escolher dispositivo específico
flutter devices
flutter run -d <device-id>
```

### Compilar para release:
```bash
flutter build apk --release
```

## 🎯 FUNCIONALIDADES QUE VOCÊ TERÁ

### 🛒 Para Clientes:
- Navegação por 8 categorias
- Busca inteligente
- Carrinho de compras
- Checkout completo
- Histórico de pedidos

### 👨‍💼 Para Administradores:
- Dashboard com estatísticas
- Gestão de produtos
- Controle de estoque
- Gerenciamento de pedidos
- Relatórios detalhados

## 🎨 DESIGN MODERNO

### Cores Principais:
- **Verde**: #4CAF50 (Frescor)
- **Laranja**: #FF9800 (Energia)
- **Azul**: #2196F3 (Confiança)
- **Cinza**: #F5F5F5 (Neutralidade)

### Características:
- Material Design 3
- Animações suaves
- Cards elevados
- Tipografia Google Fonts
- Interface responsiva

## 🔧 COMANDOS ÚTEIS

### Durante o desenvolvimento:
```bash
# Hot reload (automático ao salvar)
# Hot restart
flutter run

# Limpar cache
flutter clean

# Verificar problemas
flutter doctor

# Atualizar dependências
flutter pub upgrade

# Formatar código
dart format .
```

### Debugging:
```bash
# Executar em modo debug
flutter run --debug

# Executar com logs detalhados
flutter run --verbose

# Perfil de performance
flutter run --profile
```

## 📱 DADOS DE EXEMPLO

O projeto incluirá:
- **30+ produtos** reais com preços e estoques
- **8 categorias** completas
- **Imagens dinâmicas** para cada produto
- **Sistema de avaliações** com estrelas
- **Promoções** e descontos

## 🛠️ SOLUÇÃO DE PROBLEMAS

### Problema: "Flutter não reconhecido"
```bash
# Verificar PATH
echo $PATH
# Adicionar Flutter ao PATH
export PATH="$PATH:/caminho/para/flutter/bin"
```

### Problema: "Gradle build falhou"
```bash
# Limpar projeto
flutter clean
flutter pub get
```

### Problema: "Emulador não inicia"
```bash
# Verificar dispositivos
flutter devices
# Abrir Android Studio e criar emulador
```

## 📋 CHECKLIST FINAL

- [ ] Flutter instalado e funcionando
- [ ] VS Code configurado com extensões
- [ ] Projeto criado com `flutter create`
- [ ] Dependências instaladas com `pub get`
- [ ] Estrutura de pastas criada
- [ ] Todos os 13 arquivos implementados
- [ ] Aplicativo compilando sem erros
- [ ] Interface funcionando no emulador
- [ ] Todas as funcionalidades testadas

## 🎉 PRÓXIMOS PASSOS

Após a implementação completa, você pode:
1. **Testar** todas as funcionalidades
2. **Personalizar** cores e textos
3. **Adicionar** novas funcionalidades
4. **Otimizar** performance
5. **Publicar** na Play Store/App Store

**Vamos começar a implementação dos arquivos?** 🚀