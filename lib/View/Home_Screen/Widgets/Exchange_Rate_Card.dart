import 'package:flutter/material.dart';

class ExchangeRateCard extends StatelessWidget {
  final String title;
  final double rate;
  final double change;
  final double percent;
  final bool isPositive;
  final String currency;

  const ExchangeRateCard({
    super.key,
    required this.title,
    required this.rate,
    required this.change,
    required this.percent,
    required this.isPositive,
    required this.currency,
  });

  @override
  Widget build(BuildContext context) {
    final double width = MediaQuery.of(context).size.width;
    final bool isSmall = width <= 280;

    return Container(
      width: double.infinity,

      // 🔽 CARD PADDING REDUCED
      padding: EdgeInsets.all(width * 0.035),

      decoration: BoxDecoration(
        color: const Color(0xFF00B14F),
        borderRadius: BorderRadius.circular(22),
        boxShadow: const [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 12,
            offset: Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // TITLE
          Text(
            title,
            style: TextStyle(
              color: Colors.white70,
              fontSize: width * 0.034,
              fontWeight: FontWeight.w600,
            ),
          ),

          // 🔽 GAP REDUCED
          SizedBox(height: width * 0.035),

          // RATE + %
          Row(
            children: [
              Expanded(
                child: Text(
                  rate.toStringAsFixed(2),
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: width * 0.11,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: width * 0.028,
                  vertical: width * 0.012,
                ),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Row(
                  children: [
                    Icon(
                      isPositive
                          ? Icons.arrow_upward
                          : Icons.arrow_downward,
                      color: Colors.white,
                      size: width * 0.038,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      "${percent.abs().toStringAsFixed(2)}%",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: width * 0.033,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          // 🔽 GAP REDUCED
          SizedBox(height: width * 0.04),

          Divider(
            color: Colors.white.withOpacity(0.9),
            thickness: 0.8,
          ),

          // 🔽 GAP REDUCED
          SizedBox(height: width * 0.03),

          // BOTTOM SECTION
          if (isSmall) ...[
            Text(
              "${isPositive ? '+' : ''}${change.toStringAsFixed(2)} $currency",
              style: TextStyle(
                color: isPositive
                    ? Colors.yellowAccent
                    : Colors.redAccent.shade100,
                fontSize: width * 0.038,
                fontWeight: FontWeight.bold,
              ),
            ),

            SizedBox(height: width * 0.015),

            Container(
              width: double.infinity,
              height: 1.5,
              color: Colors.white,
            ),

            SizedBox(height: width * 0.015),

            Container(
              padding: EdgeInsets.symmetric(
                horizontal: width * 0.035,
                vertical: width * 0.01,
              ),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.2),
                borderRadius: BorderRadius.circular(18),
              ),
              child: Text(
                "Updated today",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: width * 0.03,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ] else ...[
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "${isPositive ? '+' : ''}${change.toStringAsFixed(2)} $currency",
                  style: TextStyle(
                    color: isPositive
                        ? Colors.yellowAccent
                        : Colors.redAccent.shade100,
                    fontSize: width * 0.038,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: width * 0.035,
                    vertical: width * 0.01,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: Text(
                    "Updated today",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: width * 0.03,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}
