import 'package:flutter/material.dart';
import 'features/carbon_intensity/presentation/screens/dashboard_screen.dart';
import 'app/injection_container.dart' as di;

void main() {
  di.init();
  runApp(const CarbonIntensityDashboard());
}

class CarbonIntensityDashboard extends StatelessWidget {
  const CarbonIntensityDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Carbon Intensity Dashboard',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.teal,
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
        appBarTheme: const AppBarTheme(
          centerTitle: true,
          titleTextStyle: TextStyle(
            fontSize: 18,
          ),
        ),
      ),
      home: const DashboardScreen(),
    );
  }
}
