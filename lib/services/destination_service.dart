import '../models/destination.dart';

/// Serviço responsável por fornecer os destinos turísticos.
///
/// Atualmente utiliza dados mockados em memória, mas a interface pública
/// (métodos assíncronos) já simula uma futura integração com uma API REST,
/// facilitando a substituição sem alterar as telas que o consomem.
class DestinationService {
  // Simula uma pequena latência de rede para exibir os indicadores de carregamento.
  static const _simulatedDelay = Duration(milliseconds: 600);

  /// Lista fixa de destinos fictícios (mock data).
  static final List<Destination> _mockDestinations = [
    const Destination(
      id: '1',
      name: 'Em Breve',
      city: 'Em Breve',
      country: 'Em Breve',
      description:
          'Em Breve',
      imageUrl:
          "images (1).jfif"
      averagePrice: 7200,
      category: 'Em Breve',
    ),
    const Destination(
      id: '2',
      name: 'Em Breve',
      city: 'Em Breve',
      country: 'Em Breve',
      description:
          'Em Breve',
      imageUrl:
          "images (1).jfif"
      averagePrice: 7200,
      category: 'Em Breve',
    ),
    const Destination(
      id: '3',
      name: 'Em Breve',
      city: 'Em Breve',
      country: 'Em Breve',
      description:
          'Em Breve',
      imageUrl:
          "images (1).jfif"
      averagePrice: 7200,
      category: 'Em Breve',
    ),
    const Destination(
      id: '4',
      name: 'Em Breve',
      city: 'Em Breve',
      country: 'Em Breve',
      description:
          'Em Breve',
      imageUrl:
          "images (1).jfif"
      averagePrice: 7200,
      category: 'Em Breve',
    ),
   
  /// Retorna todos os destinos disponíveis.
  Future<List<Destination>> getAllDestinations() async {
    await Future.delayed(_simulatedDelay);
    return List.unmodifiable(_mockDestinations);
  }

  /// Retorna os destinos marcados como "populares" (os mais bem avaliados),
  /// utilizados na lista horizontal da tela inicial.
  Future<List<Destination>> getPopularDestinations() async {
    await Future.delayed(_simulatedDelay);
    final sorted = [..._mockDestinations]
      ..sort((a, b) => b.rating.compareTo(a.rating));
    return sorted.take(6).toList();
  }

  /// Retorna destinos recomendados (aqui, uma seleção com preço mais
  /// acessível, simulando uma futura lógica de recomendação personalizada).
  Future<List<Destination>> getRecommendedDestinations() async {
    await Future.delayed(_simulatedDelay);
    final sorted = [..._mockDestinations]
      ..sort((a, b) => a.averagePrice.compareTo(b.averagePrice));
    return sorted;
  }

  /// Busca destinos por nome, cidade ou país (busca simples, case-insensitive).
  Future<List<Destination>> searchDestinations(String query) async {
    await Future.delayed(_simulatedDelay);
    if (query.trim().isEmpty) return getAllDestinations();

    final normalized = query.toLowerCase().trim();
    return _mockDestinations.where((d) {
      return d.name.toLowerCase().contains(normalized) ||
          d.city.toLowerCase().contains(normalized) ||
          d.country.toLowerCase().contains(normalized);
    }).toList();
  }

  /// Filtra destinos por país. Passe `null` ou string vazia para remover o filtro.
  Future<List<Destination>> filterByCountry(String? country) async {
    await Future.delayed(_simulatedDelay);
    if (country == null || country.isEmpty) return getAllDestinations();
    return _mockDestinations.where((d) => d.country == country).toList();
  }

  /// Retorna a lista de países únicos disponíveis, ordenada alfabeticamente
  /// — utilizada para popular o filtro na tela inicial.
  List<String> getAvailableCountries() {
    final countries = _mockDestinations.map((d) => d.country).toSet().toList();
    countries.sort();
    return countries;
  }

  /// Busca um destino específico pelo id. Lança [StateError] se não encontrado.
  Future<Destination> getDestinationById(String id) async {
    await Future.delayed(_simulatedDelay);
    return _mockDestinations.firstWhere((d) => d.id == id);
  }
}
