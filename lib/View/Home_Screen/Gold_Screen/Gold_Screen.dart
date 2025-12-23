import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../Models/Fuel_Model/Fuel_Model.dart';
import '../../../Services/Core/Country_api/Country_Service.dart';
import '../../../Services/Core/Fuel_Service/Fuel_Service.dart';
import '../Widgets/Cards/Blur..dart';
import '../Widgets/Cards/Fuel_Card/Fuel_Card.dart';
import '../Widgets/Custom_App_Bar.dart';
import '../Fuel_Screen/Fuel_History/Fuel_History_Screen.dart';

class GoldScreen extends StatefulWidget {
  const GoldScreen({super.key});

  @override
  State<GoldScreen> createState() => _GoldScreenState();
}

class _GoldScreenState extends State<GoldScreen> {
  bool _isRefreshed = false;

  void _handleRefresh() {
    setState(() => _isRefreshed = !_isRefreshed);
  }

  @override
  Widget build(BuildContext context) {
    final country = Provider.of<CountryService>(context);

    return Scaffold(
      backgroundColor: const Color(0xFFF6F7F9),
      appBar: CustomAppBar(
        title: "Gold Prices",
        subtitle: "Real-time gold market rates",
        onRefresh: _handleRefresh,
      ),
      body: FutureBuilder<List<FuelModel>>(
        key: ValueKey("${country.countryName}_$_isRefreshed"),
        future: FuelService.getFuelPrices(country.countryName),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const BlurLoadingCard(
              isFullScreen: true,
              type: BlurType.priceList,
            );
          }

          if (snapshot.hasError) {
            return Center(child: Text("Error: ${snapshot.error}"));
          }

          final allPrices = snapshot.data ?? [];
          final goldPrices = allPrices.where((f) => f.type == 'gold').toList();
          
          if (goldPrices.isEmpty) {
            return const Center(child: Text("No gold price data available"));
          }

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: goldPrices.length,
            itemBuilder: (context, index) {
              final gold = goldPrices[index];

              return FuelCard(
                fuel: gold,
                showHistory: true,
                currency: country.currency,
                unit: gold.unit,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => FuelHistoryScreen(
                        fuel: gold,
                        currency: country.currency,
                      ),
                    ),
                  );
                },
              );
            },
          );
        },
      ),
    );
  }
}
