import 'package:flutter/material.dart';
import 'Fuel_Card_Theme.dart';

class FuelPriceRow extends StatelessWidget {
  final double price;
  final String currency;
  final String unit;

  const FuelPriceRow({
    super.key,
    required this.price,
    required this.currency,
    required this.unit,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.baseline,
      textBaseline: TextBaseline.alphabetic,
      children: [
        Text(price.toStringAsFixed(2), style: FuelCardTheme.price),
        const SizedBox(width: 8),
        Text(
          "$currency/$unit",
          style: FuelCardTheme.subtitle,
        ),
      ],
    );
  }
}
