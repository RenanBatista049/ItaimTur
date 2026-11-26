import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:provider/provider.dart';

import '../../models/destination.dart';
import '../../services/favorites_provider.dart';
import '../../widgets/destination_list_tile.dart' show currencyFormatter;
import '../../widgets/rating_stars.dart';

/// Tela de detalhes de um destino turístico específico.
class DestinationDetailsScreen extends StatelessWidget {
  final Destination destination;

  const DestinationDetailsScreen({super.key, required this.destination});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final favoritesProvider = context.watch<FavoritesProvider>();
    final isFavorite = favoritesProvider.isFavorite(destination);

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          // Imagem grande do local, com AppBar sobreposta que recolhe ao rolar.
          SliverAppBar(
            expandedHeight: 320,
            pinned: true,
            backgroundColor: colorScheme.surface,
            leading: _buildCircleButton(
              context,
              icon: Icons.arrow_back_rounded,
              onTap: () => Navigator.of(context).maybePop(),
            ),
            actions: [
              _buildCircleButton(
                context,
                icon: isFavorite ? Icons.favorite_rounded : Icons.favorite_border_rounded,
                iconColor: isFavorite ? Colors.redAccent : null,
                onTap: () => favoritesProvider.toggleFavorite(destination),
              ),
              const SizedBox(width: 8),
            ],
            flexibleSpace: FlexibleSpaceBar(
              background: Hero(
                tag: 'destination_image_${destination.id}',
                child: CachedNetworkImage(
                  imageUrl: destination.imageUrl,
                  fit: BoxFit.cover,
                  placeholder: (context, url) =>
                      Container(color: colorScheme.surfaceContainerHighest),
                  errorWidget: (context, url, error) => Container(
                    color: colorScheme.surfaceContainerHighest,
                    child: const Icon(Icons.image_not_supported_outlined, size: 48),
                  ),
                ),
              ),
            ),
          ),

          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Nome do destino e categoria.
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Text(
                          destination.name,
                          style: Theme.of(context).textTheme.headlineSmall,
                        ),
                      ),
                      Chip(label: Text(destination.category)),
                    ],
                  ),
                  const SizedBox(height: 8),

                  // Localização.
                  Row(
                    children: [
                      Icon(Icons.location_on_rounded,
                          size: 18, color: colorScheme.primary),
                      const SizedBox(width: 4),
                      Text(
                        destination.location,
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              color: colorScheme.onSurfaceVariant,
                            ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),

                  // Avaliação em estrelas.
                  RatingStars(rating: destination.rating, size: 20),
                  const SizedBox(height: 20),

                  // Cartão com preço médio.
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: colorScheme.primaryContainer,
                      borderRadius: BorderRadius.circular(18),
                    ),
                    child: Row(
                      children: [
                        Icon(Icons.payments_rounded, color: colorScheme.onPrimaryContainer),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Preço médio da viagem',
                                style: TextStyle(color: colorScheme.onPrimaryContainer),
                              ),
                              Text(
                                currencyFormatter.format(destination.averagePrice),
                                style: TextStyle(
                                  color: colorScheme.onPrimaryContainer,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 20,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),

                  // Descrição detalhada.
                  Text('Sobre o destino', style: Theme.of(context).textTheme.titleLarge),
                  const SizedBox(height: 8),
                  Text(
                    destination.description,
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(height: 1.5),
                  ),
                  const SizedBox(height: 32),

                  // Botão principal de ação.
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: () => _showPlanTripSheet(context),
                      icon: const Icon(Icons.flight_takeoff_rounded),
                      label: const Text('Planejar Viagem'),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    ).animate().fadeIn(duration: 300.ms);
  }

  Widget _buildCircleButton(
    BuildContext context, {
    required IconData icon,
    required VoidCallback onTap,
    Color? iconColor,
  }) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: CircleAvatar(
        backgroundColor: Colors.black.withValues(alpha: 0.35),
        child: IconButton(
          icon: Icon(icon, color: iconColor ?? Colors.white),
          onPressed: onTap,
        ),
      ),
    );
  }

  /// Exibe um modal simples confirmando o planejamento da viagem.
  ///
  /// Em uma versão futura, aqui entraria um fluxo completo de seleção de
  /// datas, número de viajantes e criação de um [Trip] persistido.
  void _showPlanTripSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      showDragHandle: true,
      builder: (context) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.celebration_rounded,
                    size: 40, color: Theme.of(context).colorScheme.primary),
                const SizedBox(height: 12),
                Text(
                  'Viagem para ${destination.name} planejada!',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 8),
                const Text(
                  'Esta é uma versão de demonstração. Em breve você poderá '
                  'escolher datas, número de viajantes e forma de pagamento '
                  'diretamente por aqui.',
                ),
                const SizedBox(height: 20),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton(
                    onPressed: () => Navigator.of(context).pop(),
                    child: const Text('Entendi'),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
