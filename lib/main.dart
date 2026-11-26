import 'package:flutter/material.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:provider/provider.dart';

import 'core/router/app_router.dart';
import 'core/theme/app_theme.dart';
import 'services/favorites_provider.dart';
import 'services/theme_provider.dart';
import 'services/user_provider.dart';

Future<void> main() async {
  // Necessário antes de chamar código nativo/assíncrono antes do runApp.
  WidgetsFlutterBinding.ensureInitialized();

  // Inicializa os dados de formatação de data/moeda em pt_BR, evitando
  // erros ao usar `DateFormat`/`NumberFormat` com esse locale.
  await initializeDateFormatting('pt_BR', null);

  runApp(const TurismoApp());
}

/// Widget raiz do aplicativo.
///
/// Registra os providers globais (favoritos, tema e usuário) através do
/// [MultiProvider] e configura o [MaterialApp.router] com go_router e os
/// temas claro/escuro definidos em [AppTheme].
class TurismoApp extends StatelessWidget {
  const TurismoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => FavoritesProvider()),
        ChangeNotifierProvider(create: (_) => ThemeProvider()),
        ChangeNotifierProvider(create: (_) => UserProvider()),
      ],
      child: Consumer<ThemeProvider>(
        builder: (context, themeProvider, _) {
          return MaterialApp.router(
            title: 'Turismo App',
            debugShowCheckedModeBanner: false,
            theme: AppTheme.lightTheme,
            darkTheme: AppTheme.darkTheme,
            themeMode: themeProvider.themeMode,
            routerConfig: AppRouter.router,
          );
        },
      ),
    );
  }
}
