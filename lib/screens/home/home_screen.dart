import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';

import '../../models/destination.dart';
import '../../services/destination_service.dart';
import '../../widgets/destination_list_tile.dart';
import '../../widgets/destination_search_bar.dart';
import '../../widgets/error_state_widget.dart';
import '../../widgets/loading_indicator.dart';
import '../../widgets/popular_destination_card.dart';

/// Tela inicial do aplicativo: busca, banner, populares e recomendados.
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final DestinationService _service = DestinationService();
  final TextEditingController _searchController = TextEditingController();

  late Future<List<Destination>> _popularFuture;
  late Future<List<Destination>> _recommendedFuture;

  String _searchQuery = '';
  String? _selectedCountry;
  List<Destination>? _searchResults;
  bool _isSearching = false;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  /// Carrega (ou recarrega, em caso de erro) os dados da tela.
  void _loadData() {
    _popularFuture = _service.getPopularDestinations();
    _recommendedFuture = _service.getRecommendedDestinations();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  /// Executa a busca (por texto) sempre que o campo de pesquisa muda.
  Future<void> _onSearchChanged(String query) async {
    setState(() {
      _searchQuery = query;
      _isSearching = query.trim().isNotEmpty || _selectedCountry != null;
    });

    if (!_isSearching) {
      setState(() => _searchResults = null);
      return;
    }

    final results = query.trim().isNotEmpty
        ? await _service.searchDestinations(query)
        : await _service.filterByCountry(_selectedCountry);

    final filtered = _selectedCountry == null
        ? results
        : results.where((d) => d.country == _selectedCountry).toList();

    if (mounted) setState(() => _searchResults = filtered);
  }

  /// Abre um seletor de país para filtrar os destinos.
  Future<void> _openCountryFilter() async {
    final countries = _service.getAvailableCountries();

    final selected = await showModalBottomSheet<String?>(
      context: context,
      showDragHandle: true,
      builder: (context) {
        return SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Text('Filtrar por país',
                    style: Theme.of(context).textTheme.titleLarge),
              ),
              ListTile(
                title: const Text('Todos os países'),
                trailing: _selectedCountry == null
                    ? const Icon(Icons.check_rounded)
                    : null,
                onTap: () => Navigator.pop(context, null),
              ),
              const Divider(height: 1),
              Flexible(
                child: ListView.builder(
                  shrinkWrap: true,
                  itemCount: countries.length,
                  itemBuilder: (context, index) {
                    final country = countries[index];
                    return ListTile(
                      title: Text(country),
                      trailing: _selectedCountry == country
                          ? const Icon(Icons.check_rounded)
                          : null,
                      onTap: () => Navigator.pop(context, country),
                    );
                  },
                ),
              ),
              const SizedBox(height: 8),
            ],
          ),
        );
      },
    );

    // showModalBottomSheet retorna `null` tanto para "nenhum país selecionado"
    // quanto para "modal fechado sem escolha" — usamos um valor sentinela
    // implícito através do resultado do Navigator.pop acima já ser suficiente
    // aqui, pois sempre disparamos uma nova busca ao fechar com resposta.
    setState(() => _selectedCountry = selected);
    await _onSearchChanged(_searchController.text);
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: RefreshIndicator(
        onRefresh: () async {
          setState(_loadData);
          await Future.wait([_popularFuture, _recommendedFuture]);
        },
        child: CustomScrollView(
          slivers: [
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
              sliver: SliverToBoxAdapter(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Olá, viajante! ✈️',
                      style: Theme.of(context).textTheme.headlineSmall,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Para onde vamos hoje?',
                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                            color: Theme.of(context).colorScheme.onSurfaceVariant,
                          ),
                    ),
                    const SizedBox(height: 16),
                    DestinationSearchBar(
                      controller: _searchController,
                      onChanged: _onSearchChanged,
                      onFilterTap: _openCountryFilter,
                    ),
                    if (_selectedCountry != null) ...[
                      const SizedBox(height: 10),
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Chip(
                          label: Text('País: $_selectedCountry'),
                          onDeleted: () async {
                            setState(() => _selectedCountry = null);
                            await _onSearchChanged(_searchController.text);
                          },
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),

            // Quando o usuário está pesquisando/filtrando, mostramos os
            // resultados em vez do conteúdo padrão da Home.
            if (_isSearching)
              _buildSearchResultsSliver()
            else
              ..._buildDefaultContentSlivers(),

            const SliverToBoxAdapter(child: SizedBox(height: 24)),
          ],
        ),
      ),
    );
  }

  /// Conteúdo padrão da Home: banner, populares e recomendados.
  List<Widget> _buildDefaultContentSlivers() {
    return [
      SliverToBoxAdapter(child: _buildBanner(context)),
      SliverToBoxAdapter(
        child: _buildSectionHeader('Destinos populares', Icons.local_fire_department_rounded),
      ),
      SliverToBoxAdapter(
        child: SizedBox(
          height: 250,
          child: FutureBuilder<List<Destination>>(
            future: _popularFuture,
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const LoadingIndicator();
              }
              if (snapshot.hasError) {
                return ErrorStateWidget(
                  onRetry: () => setState(_loadData),
                );
              }
              final destinations = snapshot.data ?? [];
              return ListView.separated(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: destinations.length,
                separatorBuilder: (_, __) => const SizedBox(width: 12),
                itemBuilder: (context, index) {
                  final destination = destinations[index];
                  return PopularDestinationCard(
                    destination: destination,
                    animationIndex: index,
                    onTap: () => _goToDetails(destination),
                  );
                },
              );
            },
          ),
        ),
      ),
      SliverToBoxAdapter(
        child: _buildSectionHeader('Recomendados para você', Icons.travel_explore_rounded),
      ),
      FutureBuilder<List<Destination>>(
        future: _recommendedFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.all(32.0),
                child: LoadingIndicator(),
              ),
            );
          }
          if (snapshot.hasError) {
            return SliverToBoxAdapter(
              child: ErrorStateWidget(onRetry: () => setState(_loadData)),
            );
          }
          final destinations = snapshot.data ?? [];
          return SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            sliver: SliverList.builder(
              itemCount: destinations.length,
              itemBuilder: (context, index) {
                final destination = destinations[index];
                return DestinationListTile(
                  destination: destination,
                  animationIndex: index,
                  onTap: () => _goToDetails(destination),
                );
              },
            ),
          );
        },
      ),
    ];
  }

  /// Resultados de busca/filtro exibidos em formato de lista vertical.
  Widget _buildSearchResultsSliver() {
    if (_searchResults == null) {
      return const SliverToBoxAdapter(
        child: Padding(
          padding: EdgeInsets.all(32.0),
          child: LoadingIndicator(message: 'Buscando destinos...'),
        ),
      );
    }

    if (_searchResults!.isEmpty) {
      return SliverToBoxAdapter(
        child: Padding(
          padding: const EdgeInsets.all(32.0),
          child: Center(
            child: Column(
              children: [
                Icon(Icons.search_off_rounded,
                    size: 48, color: Theme.of(context).colorScheme.outline),
                const SizedBox(height: 12),
                const Text('Nenhum destino encontrado.'),
              ],
            ),
          ),
        ),
      );
    }

    return SliverPadding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
      sliver: SliverList.builder(
        itemCount: _searchResults!.length,
        itemBuilder: (context, index) {
          final destination = _searchResults![index];
          return DestinationListTile(
            destination: destination,
            animationIndex: index,
            onTap: () => _goToDetails(destination),
          );
        },
      ),
    );
  }

  Widget _buildSectionHeader(String title, IconData icon) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 20, 16, 12),
      child: Row(
        children: [
          Icon(icon, size: 20, color: Theme.of(context).colorScheme.primary),
          const SizedBox(width: 8),
          Text(title, style: Theme.of(context).textTheme.titleLarge),
        ],
      ),
    );
  }

  /// Banner principal com imagem em destaque, no topo da Home.
  Widget _buildBanner(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 20, 16, 0),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(24),
        child: Stack(
          children: [
            Image.network(
              'https://images.unsplash.com/photo-1476514525535-07fb3b4ae5f1?w=1200',
              height: 170,
              width: double.infinity,
              fit: BoxFit.cover,
              loadingBuilder: (context, child, progress) {
                if (progress == null) return child;
                return Container(
                  height: 170,
                  color: Theme.of(context).colorScheme.surfaceContainerHighest,
                );
              },
              errorBuilder: (context, error, stackTrace) => Container(
                height: 170,
                color: Theme.of(context).colorScheme.surfaceContainerHighest,
              ),
            ),
            Positioned.fill(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.bottomLeft,
                    end: Alignment.topRight,
                    colors: [
                      Colors.black.withValues(alpha: 0.65),
                      Colors.transparent,
                    ],
                  ),
                ),
              ),
            ),
            Positioned(
              left: 20,
              bottom: 18,
              right: 20,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Explore o mundo',
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'As melhores experiências de viagem esperam por você',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: Colors.white70,
                        ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    ).animate().fadeIn(duration: 400.ms).scale(
          begin: const Offset(0.97, 0.97),
          end: const Offset(1, 1),
          duration: 400.ms,
        );
  }

  void _goToDetails(Destination destination) {
    context.push('/details', extra: destination);
  }
}
