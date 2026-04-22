import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../domain/entities/carbon_intensity_entity.dart';

class CarbonIntensityTodayData extends StatelessWidget {
  const CarbonIntensityTodayData(this.data, {super.key});

  final List<CarbonIntensityEntity> data;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.all(16),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            getTitle(),
            const SizedBox(
              height: 12,
            ),
            _getChart(Theme.of(context)),
          ],
        ),
      ),
    );
  }

  Widget _getChart(ThemeData theme) {
    final spots = _getSpots();
    final int xLabelInterval = _getXAxisInterval(spots);

    return SizedBox(
      height: 300,
      child: LineChart(
        LineChartData(
          borderData:
              FlBorderData(border: Border.all(color: Colors.grey, width: 0.5)),
          gridData: _getGridData(xLabelInterval),
          titlesData: _getTitles(xLabelInterval),
          lineBarsData: [
            LineChartBarData(
              spots: spots,
              color: theme.colorScheme.primary,
              barWidth: 1,
              belowBarData: _getBelowBarData(theme),
              dotData: FlDotData(
                show: true,
                getDotPainter: (spot, percent, bar, index) =>
                    FlDotCirclePainter(
                  color: theme.colorScheme.primary,
                  radius: 2,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  BarAreaData _getBelowBarData(ThemeData theme) {
    return BarAreaData(
      show: true,
      gradient: LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomCenter,
        colors: [
          theme.colorScheme.primary.withValues(alpha: 0.4),
          theme.colorScheme.primary.withValues(alpha: 0.1),
        ],
      ),
    );
  }

  int _getXAxisInterval(List<FlSpot> spots) {
    int xLabelInterval;
    if (spots.length < 12) {
      xLabelInterval = 1;
    } else if (spots.length <= 24) {
      xLabelInterval = 2;
    } else {
      xLabelInterval = 4;
    }
    return xLabelInterval;
  }

  List<FlSpot> _getSpots() {
    final spots = <FlSpot>[];
    for (var i = 0; i < data.length; i++) {
      if (data[i].actual != null) {
        spots.add(FlSpot(i.toDouble(), data[i].actual!.toDouble()));
      }
    }
    return spots;
  }

  FlTitlesData _getTitles(int xLabelInterval) {
    return FlTitlesData(
      leftTitles: const AxisTitles(
        sideTitles: SideTitles(
          showTitles: true,
          reservedSize: 40,
          minIncluded: false,
          maxIncluded: false,
        ),
      ),
      rightTitles: const AxisTitles(
          sideTitles: SideTitles(
        showTitles: false,
      )),
      topTitles: const AxisTitles(
        sideTitles: SideTitles(
          showTitles: false,
        ),
      ),
      bottomTitles: AxisTitles(
        sideTitles: SideTitles(
          reservedSize: 40,
          interval: xLabelInterval.toDouble(),
          minIncluded: true,
          maxIncluded: false,
          showTitles: true,
          getTitlesWidget: (value, meta) {
            final i = value.toInt();
            return RotatedBox(
              quarterTurns: 3,
              child: Text(
                DateFormat('HH:mm').format(data[i].from),
                style: const TextStyle(fontSize: 10),
              ),
            );
          },
        ),
      ),
    );
  }

  FlGridData _getGridData(int xLabelInterval) {
    return FlGridData(
      getDrawingHorizontalLine: (value) => const FlLine(
        color: Colors.grey,
        strokeWidth: 0.2,
      ),
      getDrawingVerticalLine: (value) => const FlLine(
        color: Colors.grey,
        strokeWidth: 0.1,
      ),
      horizontalInterval: 10,
      verticalInterval: xLabelInterval.toDouble(),
    );
  }

  Row getTitle() {
    return const Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          'Today' 's intensities ',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),
        Text(
          '(gCO₂/kWh)',
          style: TextStyle(
            color: Colors.grey,
            fontSize: 12,
          ),
        ),
      ],
    );
  }
}
