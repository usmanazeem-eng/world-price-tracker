import 'package:flutter/material.dart';
import 'Fuel_Card_Theme.dart';

class FuelBadge extends StatelessWidget {
  final double percent;
  final bool isIncrease;

  const FuelBadge({
    super.key,
    required this.percent,
    required this.isIncrease,
  });

  @override
  Widget build(BuildContext context) {
    final color = isIncrease ? FuelCardTheme.green : FuelCardTheme.red;
    final bg = color.withOpacity(0.12);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          Text(isIncrease ? "↑" : "↓",
              style: TextStyle(color: color, fontWeight: FontWeight.bold)),
          const SizedBox(width: 4),
          Text(
            "${percent.abs().toStringAsFixed(1)}%",
            style: TextStyle(
              fontFamily: 'Poppins',
              fontSize: 12,
              fontWeight: FontWeight.w700,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}
