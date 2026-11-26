/// Constantes globais utilizadas em todo o aplicativo.
///
/// Centralizar esses valores facilita a manutenção e evita
/// "números/strings mágicos" espalhados pelo código.
class AppConstants {
  AppConstants._(); // Impede instanciação da classe (classe utilitária).

  // Textos gerais
  static const String appName = 'Turismo App';
  static const String appVersion = '1.0.0';
  static const String appDescription =
      'Descubra, planeje e viva as melhores experiências de viagem do mundo.';

  // Espaçamentos padrão (design system simples)
  static const double paddingSmall = 8.0;
  static const double paddingMedium = 16.0;
  static const double paddingLarge = 24.0;

  // Raios de borda padrão
  static const double radiusSmall = 8.0;
  static const double radiusMedium = 16.0;
  static const double radiusLarge = 24.0;

  // Durações de animação padrão
  static const Duration animationFast = Duration(milliseconds: 250);
  static const Duration animationMedium = Duration(milliseconds: 400);

  // Chave usada para persistir a preferência de tema (uso futuro com shared_preferences)
  static const String themePreferenceKey = 'theme_mode';
}
