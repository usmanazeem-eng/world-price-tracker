import 'package:flutter/material.dart';

class CountrySelectorCard extends StatelessWidget {
  final String label;
  final String currency;
  final String countryName;
  final Color borderColor;
  final Color bgColor;
  final VoidCallback onTap;

  const CountrySelectorCard({
    super.key,
    required this.label,
    required this.currency,
    required this.countryName,
    required this.borderColor,
    required this.bgColor,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isWeb = MediaQuery.of(context).size.width > 600;
    final width = MediaQuery.of(context).size.width;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "$label:",
          style: TextStyle(
            fontSize: isWeb ? 14 : width * 0.035,
            fontWeight: FontWeight.bold,
            color: Colors.grey,
            fontFamily: 'Poppins',
          ),
        ),
        const SizedBox(height: 6),
        InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(12),
          child: Container(
            padding: EdgeInsets.all(isWeb ? 12 : width * 0.03),
            decoration: BoxDecoration(
              color: bgColor,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: borderColor),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        currency,
                        style: TextStyle(
                          fontSize: isWeb ? 16 : width * 0.04,
                          fontWeight: FontWeight.bold,
                          fontFamily: 'Poppins',
                        ),
                      ),
                      Text(
                        countryName,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: isWeb ? 12 : width * 0.03,
                          color: Colors.grey,
                          fontFamily: 'Poppins',
                        ),
                      ),
                    ],
                  ),
                ),
                Icon(Icons.arrow_drop_down, color: borderColor),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
