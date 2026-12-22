import 'package:flutter/material.dart';
import 'package:flutter_application_2/classes/language_constants.dart';
import 'package:flutter_application_2/sensor.dart';
import 'package:flutter_application_2/widgets/my_sensor_card.dart';

/// The humidity, temperature and soil moisture cards for one [reading].
class SensorReadings extends StatelessWidget {
  const SensorReadings({
    super.key,
    required this.reading,
    required this.humidityTrend,
    required this.temperatureTrend,
    required this.soilMoistureTrend,
  });

  final Sensor reading;
  final List<double> humidityTrend;
  final List<double> temperatureTrend;
  final List<double> soilMoistureTrend;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        MySensorCard(
          value: reading.humidity,
          unit: '%',
          name: translation(context).humidity,
          assetImage: const AssetImage('assets/images/humidity_icon.png'),
          trendData: humidityTrend,
          linePoint: Colors.blue,
        ),
        const SizedBox(height: 20),
        MySensorCard(
          value: reading.temperature,
          unit: '°C',
          name: translation(context).temperature,
          assetImage: const AssetImage('assets/images/temperature_icon.png'),
          trendData: temperatureTrend,
          linePoint: Colors.redAccent,
        ),
        const SizedBox(height: 20),
        MySensorCard(
          value: reading.soilMoisture,
          unit: '%',
          name: translation(context).soilMoisture,
          assetImage: const AssetImage('assets/images/SoilMoistures.png'),
          trendData: soilMoistureTrend,
          linePoint: Colors.green,
        ),
      ],
    );
  }
}
