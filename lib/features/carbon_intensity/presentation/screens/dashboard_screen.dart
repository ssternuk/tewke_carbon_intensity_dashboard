import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../app/injection_container.dart' as di;
import '../cubit/carbon_intensity_cubit.dart';
import '../widgets/carbon_intensity_body.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Carbon Intensity Dashboard'),
      ),
      body: BlocProvider(
        create: (_) => di.getIt<CarbonIntensityCubit>()..init(),
        child: const CarbonIntensityBody(),
      ),
    );
  }
}
