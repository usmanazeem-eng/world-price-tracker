import 'package:flutter/material.dart';

import '../../../../../Models/Fuel_Model/Fuel_Model.dart';
import 'Fuel_Badge.dart';
import 'Fuel_Card_Theme.dart';
import 'Fuel_Icon_Box.dart';
import 'Fuel_Price_Row.dart';


class FuelCard extends StatelessWidget {
  final FuelModel fuel;
  final VoidCallback onTap;
  final bool showHistory;
  final String currency;
  final String unit;

  const FuelCard({
    super.key,
    required this.fuel,
    required this.onTap,
    this.showHistory = true,
    this.currency = "PKR",
    this.unit = "L",
  });

  @override
  Widget build(BuildContext context) {
    final bool isIncrease = fuel.change >= 0;
    final trendColor =
    isIncrease ? FuelCardTheme.green : FuelCardTheme.red;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.05),
              blurRadius: 15,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            // HEADER
            Row(
              children: [
                FuelIconBox(icon: _getIcon(fuel.type)),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(_getTitle(fuel.type),
                          style: FuelCardTheme.title.copyWith(fontSize: 15)),
                      if (fuel.name.isNotEmpty)
                        Text(fuel.name,
                            style: FuelCardTheme.subtitle.copyWith(fontSize: 12)),
                    ],
                  ),
                ),
                FuelBadge(
                  percent: fuel.percent,
                  isIncrease: isIncrease,
                ),
              ],
            ),

            const SizedBox(height: 12),

            // PRICE
            FuelPriceRow(
              price: fuel.price,
              currency: currency,
              unit: unit,
            ),

            const SizedBox(height: 12),
            Divider(color: Colors.grey.withValues(alpha: 0.08), height: 1),
            const SizedBox(height: 10),

            // FOOTER
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "${isIncrease ? '+' : ''}${fuel.change.toStringAsFixed(2)} vs yesterday",
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: trendColor,
                  ),
                ),
                Text("2h ago", style: FuelCardTheme.subtitle.copyWith(fontSize: 11)),
              ],
            ),

            if (showHistory) ...[
              const SizedBox(height: 8),
              Row(
                children: const [
                  Text(
                    "Tap for history",
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: FuelCardTheme.green,
                    ),
                  ),
                  Icon(Icons.arrow_right_alt_rounded,
                      size: 14, color: FuelCardTheme.green),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }

  // HELPERS
  IconData _getIcon(String type) {
    switch (type.toLowerCase()) {
      case 'diesel':
        return Icons.water_drop_outlined;
      case 'lpg':
        return Icons.propane_tank_outlined;
      case 'gold':
        return Icons.diamond_outlined;
      default:
        return Icons.local_gas_station_outlined;
    }
  }

  String _getTitle(String type) {
    switch (type.toLowerCase()) {
      case 'diesel':
        return "Diesel";
      case 'lpg':
        return "LPG";
      case 'gold':
        return "Gold (24K)";
      default:
        return "Petrol";
    }
  }
}
