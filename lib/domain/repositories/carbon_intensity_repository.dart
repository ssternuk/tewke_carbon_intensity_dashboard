import '../entities/carbon_intensity_entity.dart';

abstract class CarbonIntensityRepository {
  Future<CarbonIntensityEntity> getCurrentIntensity();
  Future<List<CarbonIntensityEntity>> getTodayIntensity();
}
