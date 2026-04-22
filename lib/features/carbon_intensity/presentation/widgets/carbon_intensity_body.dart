import '/features/carbon_intensity/presentation/widgets/carbon_intensity_live.dart';
import '/features/carbon_intensity/presentation/widgets/carbon_intensity_today.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import '../cubit/carbon_intensity_cubit.dart';
import '../cubit/carbon_intensity_state.dart';

class CarbonIntensityBody extends StatelessWidget {
  const CarbonIntensityBody({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CarbonIntensityCubit, CarbonIntensityState>(
      builder: (context, state) {
        return switch (state) {
          CarbonIntensityInitial() ||
          CarbonIntensityLoading() =>
            const Center(child: CircularProgressIndicator()),
          CarbonIntensityLoaded(
            :final current,
            :final today,
            :final lastLoaded
          ) =>
            RefreshIndicator(
              onRefresh: () => context.read<CarbonIntensityCubit>().fetchData(),
              child: ListView(
                children: [
                  Padding(
                    padding: const EdgeInsets.only(top: 8, right: 16),
                    child: Text(
                      'Updated: ${DateFormat('HH:mm').format(lastLoaded)}',
                      textAlign: TextAlign.right,
                      style: const TextStyle(fontSize: 12, color: Colors.grey),
                    ),
                  ),
                  CarbonIntensityLiveData(current),
                  CarbonIntensityTodayData(today),
                ],
              ),
            ),
          CarbonIntensityError() => const Center(
              child: Text('Whoops! An error occurred.'),
            ),
        };
      },
    );
  }
}
