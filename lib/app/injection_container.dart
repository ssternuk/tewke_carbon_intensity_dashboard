import 'package:get_it/get_it.dart';
import 'package:http/http.dart' as http;

import '../features/carbon_intensity/data/datasources/carbon_intensity_data_source.dart';
import '../features/carbon_intensity/data/repositories/carbon_intensity_repository_impl.dart';
import '../features/carbon_intensity/domain/repositories/carbon_intensity_repository.dart';
import '../features/carbon_intensity/presentation/cubit/carbon_intensity_cubit.dart';

final getIt = GetIt.instance;

void init() {
  getIt.registerFactory(
    () => CarbonIntensityCubit(repository: getIt()),
  );

  getIt.registerLazySingleton<CarbonIntensityRepository>(
    () => CarbonIntensityRepositoryImpl(remoteDataSource: getIt()),
  );

  getIt.registerLazySingleton<CarbonIntensityDataSource>(
    () => CarbonIntensityDataSourceImpl(client: getIt()),
  );

  getIt.registerLazySingleton(() => http.Client());
}
