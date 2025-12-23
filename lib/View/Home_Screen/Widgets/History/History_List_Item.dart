import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class HistoryListItem extends StatelessWidget {
  final double price;
  final DateTime date;
  final bool isToday;
  final double change;
  final String currency;
  final String? unit;

  const HistoryListItem({
    super.key,
    required this.price,
    required this.date,
    this.isToday = false,
    required this.change,
    required this.currency,
    this.unit,
  });

  @override
  Widget build(BuildContext context) {
    final isUp = change >= 0;
    final statusColor = isUp ? const Color(0xFF027A48) : const Color(0xFFB42318);
    final statusBg = isUp ? const Color(0xFFECFDF3) : const Color(0xFFFEF3F2);

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isToday ? const Color(0xFFF0FDF4).withValues(alpha: 0.5) : Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: isToday 
              ? const Color(0xFF00B14F).withValues(alpha: 0.15) 
              : const Color(0xFFEAECF0),
          width: 1.5,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.03),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildDateSection(),
              _buildChangeBadge(isUp, statusColor, statusBg),
            ],
          ),
          const SizedBox(height: 16),
          _buildPriceSection(),
        ],
      ),
    );
  }

  Widget _buildDateSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          DateFormat('EEEE, MMM d, y').format(date),
          style: const TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 14,
            fontFamily: 'Poppins',
            color: Color(0xFF344054),
          ),
        ),
        if (isToday)
          Container(
            margin: const EdgeInsets.only(top: 6),
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
            decoration: BoxDecoration(
              color: const Color(0xFF00B14F),
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Text(
              "Latest Update",
              style: TextStyle(
                color: Colors.white,
                fontSize: 10,
                fontWeight: FontWeight.w800,
                fontFamily: 'Poppins',
                letterSpacing: 0.5,
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildChangeBadge(bool isUp, Color color, Color bg) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            isUp ? Icons.trending_up_rounded : Icons.trending_down_rounded,
            size: 16,
            color: color,
          ),
          const SizedBox(width: 6),
          Text(
            "${isUp ? '+' : ''}${change.abs().toStringAsFixed(2)}",
            style: TextStyle(
              fontWeight: FontWeight.w700,
              fontSize: 13,
              fontFamily: 'Poppins',
              color: color,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPriceSection() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Text(
          price.toStringAsFixed(2),
          style: const TextStyle(
            fontSize: 30,
            fontWeight: FontWeight.w900,
            color: Color(0xFF101828),
            fontFamily: 'Poppins',
            letterSpacing: -0.5,
          ),
        ),
        const SizedBox(width: 8),
        Padding(
          padding: const EdgeInsets.only(bottom: 6),
          child: Text(
            "$currency${unit != null ? '/$unit' : ''}",
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w600,
              color: Colors.grey.shade500,
              fontFamily: 'Poppins',
            ),
          ),
        ),
      ],
    );
  }
}
