import '../../domain/entities/carbon_intensity_entity.dart';
import '../../domain/repositories/carbon_intensity_repository.dart';
import '../datasources/carbon_intensity_data_source.dart';

class CarbonIntensityRepositoryImpl implements CarbonIntensityRepository {
  final CarbonIntensityDataSource remoteDataSource;

  const CarbonIntensityRepositoryImpl({required this.remoteDataSource});

  @override
  Future<CarbonIntensityEntity> getCurrentIntensity() async {
    final result = await remoteDataSource.getCurrentIntensity();
    return result.toEntity();
  }

  @override
  Future<List<CarbonIntensityEntity>> getTodayIntensity() async {
    final result = await remoteDataSource.getTodayIntensity();
    return result.map((m) => m.toEntity()).toList();
  }
}
