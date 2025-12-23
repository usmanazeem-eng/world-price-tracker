import 'package:flutter/material.dart';
import '../../../../Models/Fuel_Model/Fuel_Model.dart';
import '../../../../Services/Core/Fuel_Service/Fuel_Service.dart';
import '../../Currency_Screen/Section_Card.dart';

import '../../Widgets/History/History_List_Item.dart';
import '../../Widgets/History_Widgets.dart';

class FuelHistoryScreen extends StatefulWidget {
  final FuelModel fuel;
  final String currency;

  const FuelHistoryScreen({
    super.key,
    required this.fuel,
    required this.currency,
  });

  @override
  State<FuelHistoryScreen> createState() => _FuelHistoryScreenState();
}

class _FuelHistoryScreenState extends State<FuelHistoryScreen> {
  int _selectedDays = 7;

  @override
  Widget build(BuildContext context) {
    final rawHistory = FuelService.history(widget.fuel.type, _selectedDays, widget.fuel.price);

    return Scaffold(
      backgroundColor: const Color(0xFFF9FAFB),
      appBar: AppBar(
        title: Text(
          "${widget.fuel.type[0].toUpperCase()}${widget.fuel.type.substring(1)} Price History",
          style: const TextStyle(
            fontFamily: 'Poppins',
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: Color(0xFF101828),
          ),
        ),
        centerTitle: false,
        leading: const BackButton(color: Color(0xFF00B14F)),
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              widget.fuel.name,
              style: const TextStyle(
                fontFamily: 'Poppins',
                fontSize: 14,
                color: Color(0xFF667085),
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 24),
            _buildDayToggles(),
            const SizedBox(height: 24),
            SectionCard(
              icon: Icons.bar_chart_rounded,
              title: "Price Trend",
              child: HistoryChart(
                history: rawHistory.reversed.toList(),
                days: _selectedDays,
              ),
            ),
            const SizedBox(height: 24),
            SectionCard(
              icon: Icons.calendar_month_outlined,
              title: "Price History",
              child: ListView.separated(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: rawHistory.length,
                separatorBuilder: (_, __) => const SizedBox(height: 12),
                itemBuilder: (context, index) {
                  final price = rawHistory[index];
                  return HistoryListItem(
                    price: price,
                    date: DateTime.now().subtract(Duration(days: index)),
                    isToday: index == 0,
                    change: (index + 1 < rawHistory.length) ? price - rawHistory[index + 1] : 0.0,
                    currency: widget.currency,
                    unit: widget.fuel.unit,
                  );
                },
              ),
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _buildDayToggles() {
    return Container(
      padding: const EdgeInsets.all(6),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFEAECF0)),
      ),
      child: Row(
        children: [
          _toggleButton("Last 7 Days", 7),
          const SizedBox(width: 8),
          _toggleButton("Last 30 Days", 30),
        ],
      ),
    );
  }

  Widget _toggleButton(String text, int value) {
    final bool isActive = _selectedDays == value;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => _selectedDays = value),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          height: 44,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: isActive ? const Color(0xFF00B14F) : Colors.transparent,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Text(
            text,
            style: TextStyle(
              fontFamily: 'Poppins',
              fontWeight: FontWeight.w700,
              fontSize: 14,
              color: isActive ? Colors.white : const Color(0xFF667085),
            ),
          ),
        ),
      ),
    );
  }
}
