import 'package:intl/intl.dart';

/// Funções utilitárias de formatação usadas em diversas partes do app.
class Formatters {
  Formatters._();

  static final DateFormat _dateFormat = DateFormat('dd/MM/yyyy', 'pt_BR');

  /// Formata uma data no padrão brasileiro (ex: 25/12/2026).
  static String formatDate(DateTime date) => _dateFormat.format(date);

  /// Trunca um texto longo, adicionando reticências ao final.
  static String truncate(String text, int maxLength) {
    if (text.length <= maxLength) return text;
    return '${text.substring(0, maxLength).trim()}...';
  }
}
