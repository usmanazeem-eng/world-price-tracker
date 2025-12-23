import 'package:flutter/material.dart';
import 'Nav_Item.dart';

class CustomBottomNav extends StatelessWidget {
  final int currentIndex;
  final Function(int) onTap;

  const CustomBottomNav({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(28),
          topRight: Radius.circular(28),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 20,
            offset: const Offset(0, -5),
          ),
        ],
      ),
      child: SafeArea(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _buildNavItem(0, Icons.home_rounded, Icons.home_outlined, "Home", width),
            _buildNavItem(1, Icons.local_gas_station_rounded, Icons.local_gas_station_outlined, "Fuel", width),
            _buildNavItem(2, Icons.diamond_rounded, Icons.diamond_outlined, "Gold", width),
            _buildNavItem(3, Icons.currency_exchange_rounded, Icons.currency_exchange_outlined, "Rates", width),
          ],
        ),
      ),
    );
  }

  Widget _buildNavItem(int index, IconData activeIcon, IconData inactiveIcon, String label, double width) {
    final isActive = currentIndex == index;
    return NavItem(
      icon: isActive ? activeIcon : inactiveIcon,
      label: label,
      isActive: isActive,
      width: width,
      onTap: () => onTap(index),
    );
  }
}
