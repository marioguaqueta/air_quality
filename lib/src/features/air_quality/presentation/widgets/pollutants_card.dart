import 'package:flutter/material.dart';

class Pollutant {
  final String name;
  final String value; // incluye unidades: '55.4 µg/m³' o '0.9 ppm'
  const Pollutant(this.name, this.value);
}

class PollutantsCard extends StatelessWidget {
  final List<Pollutant> pollutants; // esperado: 6 items (3 y 3)
  const PollutantsCard({super.key, required this.pollutants});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    // Para que coincida con el mock:
    // izquierda: PM2.5, PM10, O3 | derecha: NO2, SO2, CO
    final left = pollutants.length >= 3 ? pollutants.take(3).toList() : pollutants;
    final right = pollutants.length >= 6 ? pollutants.skip(3).take(3).toList() : <Pollutant>[];

    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Monitoreo de contaminantes',
                style: Theme.of(context)
                    .textTheme
                    .titleMedium
                    ?.copyWith(fontWeight: FontWeight.w700)),
            const SizedBox(height: 8),

            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(child: _ColumnList(items: left, hintColor: cs.onSurfaceVariant)),
                const SizedBox(width: 12),
                Expanded(child: _ColumnList(items: right, hintColor: cs.onSurfaceVariant)),
              ],
            ),

            const SizedBox(height: 8),
            Align(
              alignment: Alignment.centerRight,
              child: FloatingActionButton.small(
                onPressed: () {},
                child: const Icon(Icons.smart_toy_outlined),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ColumnList extends StatelessWidget {
  final List<Pollutant> items;
  final Color hintColor;
  const _ColumnList({required this.items, required this.hintColor});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: items
          .map((p) => Padding(
                padding: const EdgeInsets.symmetric(vertical: 6),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(p.name, style: const TextStyle(fontWeight: FontWeight.w600)),
                    const SizedBox(height: 2),
                    Text(p.value, style: TextStyle(color: hintColor)),
                  ],
                ),
              ))
          .toList(),
    );
  }
}
