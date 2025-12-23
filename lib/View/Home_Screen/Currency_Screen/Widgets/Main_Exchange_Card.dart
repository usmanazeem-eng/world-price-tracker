import 'package:flutter/material.dart';
import '../../../../Models/exchange_rate_model.dart';
import '../../../../Services/Core/Country_api/Country_Service.dart';
import '../Currency_History_Screen.dart';

class MainExchangeCard extends StatelessWidget {
  final CountryService country;
  final ExchangeRateData data;

  const MainExchangeCard({super.key, required this.country, required this.data});

  @override
  Widget build(BuildContext context) {
    final isPositive = data.changeAmount >= 0;
    final isWeb = MediaQuery.of(context).size.width > 600;

    return Center(
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: isWeb ? 500 : double.infinity),
        child: InkWell(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => CurrencyHistoryScreen(
                  baseCurrency: country.baseCurrency,
                  targetCurrency: country.currency,
                  currentRate: data.currentRate,
                ),
              ),
            );
          },
          borderRadius: BorderRadius.circular(28),
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF00B14F), Color(0xFF00893C)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(28),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFF00B14F).withOpacity(0.3),
                  blurRadius: 20,
                  offset: const Offset(0, 10),
                ),
              ],
            ),
            child: Column(
              children: [
                Text(
                  "1 ${country.baseCurrency} equals",
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.9),
                    fontSize: isWeb ? 18 : 15,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  "${data.currentRate.toStringAsFixed(2)} ${country.currency}",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: isWeb ? 40 : 34,
                    fontWeight: FontWeight.w900,
                    letterSpacing: -0.5,
                  ),
                ),
                const SizedBox(height: 20),
                _buildTrendingBadge(isPositive),
                const SizedBox(height: 24),
                Divider(color: Colors.white.withOpacity(0.2)),
                const SizedBox(height: 16),
                _buildHistoryFooter(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTrendingBadge(bool isPositive) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.2),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            isPositive ? Icons.trending_up : Icons.trending_down,
            color: Colors.white,
            size: 18,
          ),
          const SizedBox(width: 8),
          Text(
            "${isPositive ? '+' : ''}${data.changeAmount.toStringAsFixed(2)} (${data.changePercentage.toStringAsFixed(2)}%)",
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w600,
              fontSize: 15,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHistoryFooter() {
    return const Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(Icons.history, color: Colors.white70, size: 16),
        SizedBox(width: 6),
        Text(
          "Tap to view rate history",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w500,
            fontSize: 13,
          ),
        ),
      ],
    );
  }
}
