import 'destination.dart';

/// Status possíveis de uma viagem planejada.
enum TripStatus { planned, ongoing, completed, cancelled }

/// Representa uma viagem planejada pelo usuário para um [Destination].
class Trip {
  final String id;
  final Destination destination;
  final DateTime startDate;
  final DateTime endDate;
  final int travelers;
  final TripStatus status;

  const Trip({
    required this.id,
    required this.destination,
    required this.startDate,
    required this.endDate,
    this.travelers = 1,
    this.status = TripStatus.planned,
  });

  /// Duração da viagem em dias.
  int get durationInDays => endDate.difference(startDate).inDays;

  /// Custo total estimado, com base no preço médio do destino.
  double get estimatedTotalCost => destination.averagePrice * travelers;

  Trip copyWith({
    String? id,
    Destination? destination,
    DateTime? startDate,
    DateTime? endDate,
    int? travelers,
    TripStatus? status,
  }) {
    return Trip(
      id: id ?? this.id,
      destination: destination ?? this.destination,
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
      travelers: travelers ?? this.travelers,
      status: status ?? this.status,
    );
  }
}
