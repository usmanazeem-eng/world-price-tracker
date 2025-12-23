import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../Models/Fuel_Model/Fuel_Model.dart';
import '../../../Services/Core/Country_api/Country_Service.dart';
import '../../../Services/Core/Fuel_Service/Fuel_Service.dart';
import '../Widgets/Cards/Blur..dart';
import '../Widgets/Cards/Fuel_Card/Fuel_Card.dart';
import '../Widgets/Custom_App_Bar.dart';
import 'Fuel_History/Fuel_History_Screen.dart';

class FuelScreen extends StatefulWidget {
  const FuelScreen({super.key});

  @override
  State<FuelScreen> createState() => _FuelScreenState();
}

class _FuelScreenState extends State<FuelScreen> {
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
        title: "Fuel Prices",
        subtitle: "Latest petroleum rates",
        onRefresh: _handleRefresh,
      ),
      body: FutureBuilder<List<FuelModel>>(
        key: ValueKey("${country.countryName}_$_isRefreshed"),
        future: FuelService.getFuelPrices(country.countryName),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const BlurLoadingCard(isFullScreen: true);
          }

          if (snapshot.hasError) {
            return Center(child: Text("Error: ${snapshot.error}"));
          }

          final allFuels = snapshot.data ?? [];
          final fuels = allFuels.where((f) => f.type != 'gold').toList();

          return fuels.isEmpty 
            ? const Center(child: Text("No fuel data available"))
            : ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: fuels.length,
                itemBuilder: (context, index) {
                  final fuel = fuels[index];

                  return FuelCard(
                    fuel: fuel,
                    showHistory: true,
                    currency: country.currency,
                    unit: fuel.unit,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => FuelHistoryScreen(
                            fuel: fuel,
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
