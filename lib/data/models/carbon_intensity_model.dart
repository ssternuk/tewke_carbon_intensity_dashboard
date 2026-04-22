import '../../domain/entities/carbon_intensity_entity.dart';

class CarbonIntensityModel {
  final DateTime from;
  final DateTime to;
  final int forecast;
  final int? actual;
  final String index;

  const CarbonIntensityModel({
    required this.from,
    required this.to,
    required this.forecast,
    required this.actual,
    required this.index,
  });

  factory CarbonIntensityModel.fromJson(Map<String, dynamic> json) {
    final intensity = json['intensity'] as Map<String, dynamic>;
    return CarbonIntensityModel(
      from: DateTime.parse(json['from'] as String),
      to: DateTime.parse(json['to'] as String),
      forecast: intensity['forecast'] as int,
      actual: intensity['actual'] as int?,
      index: intensity['index'] as String,
    );
  }

  CarbonIntensityEntity toEntity() {
    return CarbonIntensityEntity(
      from: from,
      to: to,
      forecast: forecast,
      actual: actual,
      index: index,
    );
  }
}
