import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../models/destination.dart';
import '../../services/favorites_provider.dart';
import '../../widgets/destination_list_tile.dart';

/// Tela de favoritos: exibe os destinos salvos pelo usuário.
///
/// Utiliza `context.watch` através do [Consumer], o que garante atualização
/// em tempo real assim que um destino é adicionado ou removido dos favoritos
/// em qualquer outra parte do app.
class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Meus Favoritos', style: Theme.of(context).textTheme.headlineSmall),
                Consumer<FavoritesProvider>(
                  builder: (context, provider, _) {
                    if (provider.count == 0) return const SizedBox.shrink();
                    return TextButton.icon(
                      onPressed: () => _confirmClearAll(context, provider),
                      icon: const Icon(Icons.delete_outline_rounded),
                      label: const Text('Limpar'),
                    );
                  },
                ),
              ],
            ),
          ),
          Expanded(
            child: Consumer<FavoritesProvider>(
              builder: (context, provider, _) {
                final favorites = provider.favorites;

                if (favorites.isEmpty) {
                  return _buildEmptyState(context);
                }

                return ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: favorites.length,
                  itemBuilder: (context, index) {
                    final Destination destination = favorites[index];
                    return DestinationListTile(
                      destination: destination,
                      animationIndex: index,
                      onTap: () => context.push('/details', extra: destination),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.favorite_border_rounded,
              size: 64,
              color: Theme.of(context).colorScheme.outline,
            ),
            const SizedBox(height: 16),
            Text(
              'Você ainda não tem favoritos',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            Text(
              'Toque no ícone de coração em qualquer destino para salvá-lo aqui.',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
            ),
          ],
        ),
      ),
    );
  }

  void _confirmClearAll(BuildContext context, FavoritesProvider provider) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Limpar favoritos'),
        content: const Text('Tem certeza que deseja remover todos os destinos favoritos?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancelar'),
          ),
          FilledButton(
            onPressed: () {
              provider.clearFavorites();
              Navigator.of(context).pop();
            },
            child: const Text('Limpar'),
          ),
        ],
      ),
    );
  }
}
