import 'package:flutter/foundation.dart';

import '../models/destination.dart';

/// Gerencia a lista de destinos favoritados pelo usuário.
///
/// Utiliza [ChangeNotifier] (padrão do pacote `provider`) para notificar
/// automaticamente todas as telas que exibem favoritos sempre que a lista
/// é alterada — garantindo a "atualização em tempo real" pedida no requisito.
class FavoritesProvider extends ChangeNotifier {
  final List<Destination> _favorites = [];

  /// Lista somente leitura dos destinos favoritos.
  List<Destination> get favorites => List.unmodifiable(_favorites);

  int get count => _favorites.length;

  bool isFavorite(Destination destination) {
    return _favorites.any((d) => d.id == destination.id);
  }

  /// Adiciona ou remove um destino da lista de favoritos.
  void toggleFavorite(Destination destination) {
    if (isFavorite(destination)) {
      _favorites.removeWhere((d) => d.id == destination.id);
    } else {
      _favorites.add(destination);
    }
    // Notifica todos os widgets ouvintes (ex: ícone de coração, tela de favoritos).
    notifyListeners();
  }

  void removeFavorite(Destination destination) {
    _favorites.removeWhere((d) => d.id == destination.id);
    notifyListeners();
  }

  void clearFavorites() {
    _favorites.clear();
    notifyListeners();
  }
}
