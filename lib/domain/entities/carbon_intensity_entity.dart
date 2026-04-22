import 'package:equatable/equatable.dart';

class CarbonIntensityEntity extends Equatable {
  final DateTime from;
  final DateTime to;
  final int forecast;
  final int? actual;
  final String index;

  const CarbonIntensityEntity({
    required this.from,
    required this.to,
    required this.forecast,
    required this.actual,
    required this.index,
  });

  @override
  List<Object?> get props => [
        from,
        to,
        forecast,
        actual,
        index,
      ];
}
