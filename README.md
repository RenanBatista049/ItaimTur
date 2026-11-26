# Turismo App

Template moderno e profissional de aplicativo de turismo, desenvolvido em
Flutter (Material Design 3), pronto para servir de base para um app real.

## ✨ Funcionalidades

- **Início**: busca de destinos, banner em destaque, lista horizontal de
  populares e lista vertical de recomendados, com filtro por país.
- **Detalhes**: imagem grande, avaliação, descrição, localização, preço médio
  e botão "Planejar Viagem".
- **Favoritos**: favoritar/desfavoritar destinos com atualização em tempo
  real em todo o app.
- **Perfil**: dados do usuário e configurações (incluindo tema claro/escuro).
- **Sobre o Aplicativo**: informações gerais do template.

## 🏗️ Arquitetura

```
lib/
  core/        # constantes, tema (claro/escuro) e configuração de rotas
  models/      # Destination, AppUser, Trip
  services/    # DestinationService (mock) e Providers (estado global)
  screens/     # telas do app, organizadas por funcionalidade
  widgets/     # componentes reutilizáveis (cards, busca, estrelas, etc.)
  utils/       # funções utilitárias (formatação)
```

- **Gerenciamento de estado**: `provider` (ChangeNotifier).
- **Navegação**: `go_router`.
- **Imagens**: `cached_network_image` (cache automático + placeholders).
- **Animações**: `flutter_animate`.
- **Formatação**: `intl` (datas e moeda em R$).

Os dados são mockados em `DestinationService` (12 destinos fictícios),
simulando uma futura API REST — basta substituir a implementação interna
para integrar um backend real sem alterar as telas.

## ▶️ Como executar

```bash
flutter pub get
flutter run
```

Requer Flutter na versão estável mais recente (SDK Dart >= 3.4.0).

## 🚀 Possíveis expansões futuras

- Autenticação real (Firebase Auth, backend próprio).
- Persistência de favoritos (SQLite, Hive ou backend).
- Fluxo completo de reserva/pagamento na tela de detalhes.
- Internacionalização (i18n) com múltiplos idiomas.
- Testes automatizados (unitários e de widget).
