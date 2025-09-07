import 'package:flutter/material.dart';

class Climate {
  final double tempC;
  final int humidityPct;
  final double windKmh;
  const Climate(this.tempC, this.humidityPct, this.windKmh);
}

class ClimateCard extends StatelessWidget {
  final Climate climate;
  const ClimateCard({super.key, required this.climate});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Factores climáticos',
                style: Theme.of(context)
                    .textTheme
                    .titleMedium
                    ?.copyWith(fontWeight: FontWeight.w700)),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _IconStat(icon: Icons.thermostat, label: '${climate.tempC.toStringAsFixed(0)}°C', color: cs.primary),
                _IconStat(icon: Icons.water_drop_outlined, label: '${climate.humidityPct}%', color: cs.primary),
                _IconStat(icon: Icons.air, label: '≈ ${climate.windKmh.toStringAsFixed(0)} km/h', color: cs.primary),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _IconStat extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  const _IconStat({required this.icon, required this.label, required this.color});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 18, color: color),
        const SizedBox(width: 6),
        Text(label),
      ],
    );
  }
}
