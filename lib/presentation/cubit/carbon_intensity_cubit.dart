import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/repositories/carbon_intensity_repository.dart';
import 'carbon_intensity_state.dart';

class CarbonIntensityCubit extends Cubit<CarbonIntensityState> {
  final CarbonIntensityRepository repository;
  Timer? _refreshTimer;

  CarbonIntensityCubit({
    required this.repository,
  }) : super(const CarbonIntensityInitial());

  Future<void> init() async {
    emit(const CarbonIntensityLoading());
    await _fetchData();

    _refreshTimer = Timer.periodic(
      const Duration(minutes: 5),
      (_) => _fetchData(),
    );
  }

  Future<void> fetchData() async {
    await _fetchData();
  }

  Future<void> _fetchData() async {
    try {
      final currentIntensity = await repository.getCurrentIntensity();
      final todayIntensity = await repository.getTodayIntensity();
      emit(CarbonIntensityLoaded(
        current: currentIntensity,
        today: todayIntensity,
      ));
    } catch (e, stackTrace) {
      print('Error fetching data: $e');
      print('Stack trace: $stackTrace');
      emit(const CarbonIntensityError());
    }
  }

  @override
  Future<void> close() {
    _refreshTimer?.cancel();
    return super.close();
  }
}
