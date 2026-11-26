/// Representa um destino turístico disponível no aplicativo.
class Destination {
  final String id;
  final String name;
  final String city;
  final String country;
  final String description;
  final String imageUrl;

  /// Avaliação média do destino, de 0.0 a 5.0.
  final double rating;

  /// Preço médio estimado da viagem, em BRL.
  final double averagePrice;

  /// Categoria/tag usada em filtros e busca (ex: "Praia", "Montanha", "Cidade").
  final String category;

  const Destination({
    required this.id,
    required this.name,
    required this.city,
    required this.country,
    required this.description,
    required this.imageUrl,
    required this.rating,
    required this.averagePrice,
    required this.category,
  });

  /// Localização formatada para exibição (ex: "Paris, França").
  String get location => '$city, $country';

  /// Cria uma cópia do destino com campos opcionalmente sobrescritos.
  Destination copyWith({
    String? id,
    String? name,
    String? city,
    String? country,
    String? description,
    String? imageUrl,
    double? rating,
    double? averagePrice,
    String? category,
  }) {
    return Destination(
      id: id ?? this.id,
      name: name ?? this.name,
      city: city ?? this.city,
      country: country ?? this.country,
      description: description ?? this.description,
      imageUrl: imageUrl ?? this.imageUrl,
      rating: rating ?? this.rating,
      averagePrice: averagePrice ?? this.averagePrice,
      category: category ?? this.category,
    );
  }

  factory Destination.fromJson(Map<String, dynamic> json) {
    return Destination(
      id: json['id'] as String,
      name: json['name'] as String,
      city: json['city'] as String,
      country: json['country'] as String,
      description: json['description'] as String,
      imageUrl: json['imageUrl'] as String,
      rating: (json['rating'] as num).toDouble(),
      averagePrice: (json['averagePrice'] as num).toDouble(),
      category: json['category'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'city': city,
      'country': country,
      'description': description,
      'imageUrl': imageUrl,
      'rating': rating,
      'averagePrice': averagePrice,
      'category': category,
    };
  }

  @override
  bool operator ==(Object other) => other is Destination && other.id == id;

  @override
  int get hashCode => id.hashCode;
}
