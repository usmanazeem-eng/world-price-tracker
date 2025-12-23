import 'package:flutter/material.dart';
import '../../../Services/Core/Fuel_Service/Fuel_Service.dart';

import '../Widgets/History/History_List_Item.dart';
import '../Widgets/History_Widgets.dart';
import 'Section_Card.dart';

class CurrencyHistoryScreen extends StatefulWidget {
  final String baseCurrency;
  final String targetCurrency;
  final double currentRate;

  const CurrencyHistoryScreen({
    super.key,
    required this.baseCurrency,
    required this.targetCurrency,
    required this.currentRate,
  });

  @override
  State<CurrencyHistoryScreen> createState() => _CurrencyHistoryScreenState();
}

class _CurrencyHistoryScreenState extends State<CurrencyHistoryScreen> {
  int _selectedDays = 7;

  @override
  Widget build(BuildContext context) {
    final rawHistory = FuelService.history("currency", _selectedDays, widget.currentRate);

    return Scaffold(
      backgroundColor: const Color(0xFFF9FAFB),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildBackNavigation(),
              const SizedBox(height: 24),
              _buildHeader(),
              const SizedBox(height: 24),
              _buildDayToggles(),
              const SizedBox(height: 24),
              SectionCard(
                icon: Icons.bar_chart_rounded,
                title: "Exchange Rate Trend",
                child: HistoryChart(history: rawHistory.reversed.toList(), days: _selectedDays),
              ),
              const SizedBox(height: 24),
              SectionCard(
                icon: Icons.calendar_today_rounded,
                title: "Rate History",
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
                      change: (index + 1 < rawHistory.length) ? price - rawHistory[index + 1] : 0.05,
                      currency: widget.targetCurrency,
                    );
                  },
                ),
              ),
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildBackNavigation() {
    return InkWell(
      onTap: () => Navigator.pop(context),
      borderRadius: BorderRadius.circular(8),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 2),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: const [
            Icon(Icons.arrow_back, size: 20, color: Color(0xFF00B14F)),
            SizedBox(width: 8),
            Text(
              "Back to Currency",
              style: TextStyle(
                color: Color(0xFF00B14F),
                fontWeight: FontWeight.w700,
                fontSize: 16,
                fontFamily: 'Poppins',
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "${widget.baseCurrency} → ${widget.targetCurrency} Exchange\nHistory",
          style: const TextStyle(
            fontFamily: 'Poppins',
            fontSize: 26,
            fontWeight: FontWeight.w800,
            color: Color(0xFF101828),
            height: 1.2,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          "Real-time historical exchange rates performance",
          style: TextStyle(
            fontFamily: 'Poppins',
            fontSize: 14,
            color: Colors.grey.shade500,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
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
