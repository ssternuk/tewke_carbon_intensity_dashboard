import '../../domain/entities/carbon_intensity_entity.dart';

sealed class CarbonIntensityState {
  const CarbonIntensityState();
}

class CarbonIntensityInitial extends CarbonIntensityState {
  const CarbonIntensityInitial();
}

class CarbonIntensityLoading extends CarbonIntensityState {
  const CarbonIntensityLoading();
}

class CarbonIntensityLoaded extends CarbonIntensityState {
  final CarbonIntensityEntity current;
  final List<CarbonIntensityEntity> today;
  final DateTime lastLoaded = DateTime.now();

  CarbonIntensityLoaded({required this.current, required this.today});
}

class CarbonIntensityError extends CarbonIntensityState {
  const CarbonIntensityError();
}
