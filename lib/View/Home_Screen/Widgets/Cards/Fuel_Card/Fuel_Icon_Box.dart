import 'package:flutter/material.dart';

class FuelIconBox extends StatelessWidget {
  final IconData icon;

  const FuelIconBox({super.key, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 48,
      height: 48,
      decoration: BoxDecoration(
        color: const Color(0xFFF9FAFB),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Icon(icon, size: 24, color: const Color(0xFF667085)),
    );
  }
}
