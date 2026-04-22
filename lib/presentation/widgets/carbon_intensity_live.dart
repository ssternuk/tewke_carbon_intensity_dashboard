import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../domain/entities/carbon_intensity_entity.dart';
import '../utils/intensity_level.dart';

const _maxIntensity = 500.0;

class CarbonIntensityLiveData extends StatelessWidget {
  const CarbonIntensityLiveData(this.data, {super.key});
  final CarbonIntensityEntity data;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final level = IntensityLevel.fromString(data.index);

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            _getTimeRow(),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _getCurrentActual(level, theme),
                _getCurrentForecast(),
              ],
            ),
            const SizedBox(height: 16),
            _getIndexRow(level),
          ],
        ),
      ),
    );
  }

  Widget _getTimeRow() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Icon(Icons.access_time, size: 16, color: Colors.grey),
        const SizedBox(width: 4),
        Text(
          '${DateFormat('HH:mm').format(data.from)} - ${DateFormat('HH:mm').format(data.to)}',
          style: const TextStyle(color: Colors.grey, fontSize: 13),
        ),
      ],
    );
  }

  Widget _getCurrentActual(IntensityLevel level, ThemeData theme) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Stack(
        alignment: Alignment.center,
        children: [
          SizedBox(
            width: 120,
            height: 120,
            child: CircularProgressIndicator(
              value: (data.actual ?? 0) / _maxIntensity,
              color: level.color,
              backgroundColor: Colors.grey[800],
              strokeWidth: 8.0,
              strokeCap: StrokeCap.round,
            ),
          ),
          Column(
            children: [
              Text(
                '${data.actual ?? '-'}',
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: theme.colorScheme.primary,
                ),
              ),
              const Text(
                'gCO₂/kWh',
                style: TextStyle(
                  color: Colors.grey,
                  fontSize: 12,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _getCurrentForecast() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.black45,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Forecast',
            style: TextStyle(color: Colors.grey, fontSize: 12),
          ),
          const SizedBox(height: 4),
          Row(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              Text(
                '${data.forecast}',
                style:
                    const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(width: 4),
              const Text(
                'gCO₂/kWh',
                style: TextStyle(color: Colors.grey, fontSize: 12),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _getIndexRow(IntensityLevel level) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(level.icon, color: level.color, size: 20),
        const SizedBox(width: 6),
        Text(
          data.index,
          style: TextStyle(
            color: level.color,
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}
