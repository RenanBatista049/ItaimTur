import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../models/destination.dart';
import '../../screens/about/about_screen.dart';
import '../../screens/details/destination_details_screen.dart';
import '../../screens/home/main_shell_screen.dart';

/// Configuração central de rotas do aplicativo, utilizando `go_router`.
///
/// Manter o roteador isolado em `core/router` facilita a leitura de todo o
/// fluxo de navegação do app em um único lugar.
class AppRouter {
  AppRouter._();

  static final GoRouter router = GoRouter(
    initialLocation: '/',
    routes: [
      GoRoute(
        path: '/',
        name: 'home',
        builder: (context, state) => const MainShellScreen(),
      ),
      GoRoute(
        path: '/details',
        name: 'details',
        builder: (context, state) {
          // O destino selecionado é passado via `extra`, evitando serializar
          // todo o objeto na URL.
          final destination = state.extra as Destination;
          return DestinationDetailsScreen(destination: destination);
        },
      ),
      GoRoute(
        path: '/about',
        name: 'about',
        builder: (context, state) => const AboutScreen(),
      ),
    ],

    // Tela simples de erro para rotas desconhecidas.
    errorBuilder: (context, state) => Scaffold(
      appBar: AppBar(title: const Text('Página não encontrada')),
      body: Center(
        child: Text('Rota "${state.uri}" não existe.'),
      ),
    ),
  );
}
