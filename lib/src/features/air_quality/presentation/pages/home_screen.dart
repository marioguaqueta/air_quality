import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../widgets/alert_card.dart';
import '../widgets/climate_card.dart';
import '../widgets/pollutants_card.dart';

// Mocks (puedes cambiarlos a tus providers reales)
final climateProvider = Provider((_) => const Climate(25.0, 68, 5.0));
final pollutantsProvider = Provider<List<Pollutant>>((_) => const [
  Pollutant('PM2.5', '55.4 µg/m³'),
  Pollutant('PM10', '80.2 µg/m³'),
  Pollutant('O3',   '35.6 µg/m³'),
  Pollutant('NO2',  '45.3 µg/m³'),
  Pollutant('SO2',  '12.1 µg/m³'),
  Pollutant('CO',   '0.9 ppm'),
]);

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final climate = ref.watch(climateProvider);
    final pollutants = ref.watch(pollutantsProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Calidad del Aire'), centerTitle: true),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          AlertCard(
            level: 6,
            eta: 'en 2h',
            advisory: 'Riesgo para asmáticos. Evita ejercicio al aire libre. Usa mascarilla.',
            onTap: () {},
          ),
          const SizedBox(height: 16),
          ClimateCard(climate: climate),
          const SizedBox(height: 16),
          PollutantsCard(pollutants: pollutants),
        ],
      ),
    );
  }
}
