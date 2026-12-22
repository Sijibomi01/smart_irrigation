import 'package:flutter/material.dart';
import 'package:flutter_application_2/flutter_gen/gen_l10n/app_localizations.dart';
import 'package:flutter_application_2/sensor.dart';
import 'package:flutter_application_2/widgets/my_sensor_card.dart';
import 'package:flutter_application_2/widgets/sensor_readings.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('parses the string values the device writes', () {
    final sensor = Sensor.fromJson(const {
      'Humidity': '61.50',
      'Temperature': '24.00',
      'SoilMoisture': '37.00',
      'LED_PIN_CONTROL1': 'true',
      'LED_PIN_CONTROL2': 'false',
    });

    expect(sensor.humidity, 61.5);
    expect(sensor.temperature, 24);
    expect(sensor.soilMoisture, 37);
    expect(sensor.ledState1, isTrue);
    expect(sensor.ledState2, isFalse);
  });

  test('falls back to zero and off when fields are missing', () {
    final sensor = Sensor.fromJson(const {});

    expect(sensor.soilMoisture, 0);
    expect(sensor.ledState4, isFalse);
  });

  testWidgets('each card shows its own reading', (tester) async {
    await tester.binding.setSurfaceSize(const Size(500, 900));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    const reading = Sensor(
      humidity: 61,
      temperature: 24,
      soilMoisture: 37,
      ledState1: false,
      ledState2: false,
      ledState3: false,
      ledState4: false,
    );

    await tester.pumpWidget(
      const MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(
          body: SensorReadings(
            reading: reading,
            humidityTrend: [60, 61],
            temperatureTrend: [23, 24],
            soilMoistureTrend: [36, 37],
          ),
        ),
      ),
    );
    await tester.pump();

    MySensorCard card(String name) => tester.widget(
          find.ancestor(of: find.text(name), matching: find.byType(MySensorCard)),
        );
    expect(card('Humidity').value, 61);
    expect(card('Temperature').value, 24);
    expect(card('Soil Moisture').value, 37);
  });
}

