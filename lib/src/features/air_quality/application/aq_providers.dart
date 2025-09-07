import 'package:flutter_riverpod/flutter_riverpod.dart';

class Climate {
  final double tempC;
  final int humidityPct;
  final double windKmh;
  const Climate(this.tempC, this.humidityPct, this.windKmh);
}

class Pollutant {
  final String name;
  final String value;
  const Pollutant(this.name, this.value);
}

final climateProvider = Provider<Climate>((ref) {
  return const Climate(25.0, 68, 5.0);
});

final pollutantsProvider = Provider<List<Pollutant>>((ref) {
  return const [
    Pollutant('PM2.5', '55.4 µg/m³'),
    Pollutant('PM10', '80.2 µg/m³'),
    Pollutant('O3', '35.6 µg/m³'),
    Pollutant('NO2', '45.3 µg/m³'),
    Pollutant('SO2', '12.1 µg/m³'),
    Pollutant('CO', '0.9 ppm'),
  ];
});
