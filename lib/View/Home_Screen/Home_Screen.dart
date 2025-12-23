import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../Models/Fuel_Model/Fuel_Model.dart';
import '../../Models/exchange_rate_model.dart';
import '../../Services/Core/Country_api/Country_Service.dart';
import '../../Services/Core/EXchange_Api/Exchange_Rate_Service.dart';
import '../../Services/Core/Fuel_Service/Fuel_Service.dart';

import '../Countries_List/Country_Selector_Screen.dart';
import 'Currency_Screen/Currency_Screen.dart';
import 'Fuel_Screen/Fuel_Screen.dart';
import 'Gold_Screen/Gold_Screen.dart';
import 'Widgets/Cards/Blur..dart';
import 'Widgets/Cards/Fuel_Card/Fuel_Card.dart';
import 'Widgets/Custom_App_Bar.dart';
import 'Widgets/Custom_Bottom.dart';
import 'Widgets/exchange_rate_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    final country = context.watch<CountryService>();
    final width = MediaQuery.of(context).size.width;

    return Scaffold(
      // Show CustomAppBar ONLY for the first screen (index 0)
      appBar: _currentIndex == 0 
          ? CustomAppBar(
              title: "${country.countryName} Price Tracker",
              onRefresh: () => setState(() {}),
            ) 
          : null,
      body: _buildBody(country, width),
      bottomNavigationBar: CustomBottomNav(
        currentIndex: _currentIndex,
        onTap: (i) => setState(() => _currentIndex = i),
      ),
    );
  }

  Widget _buildBody(CountryService country, double width) {
    switch (_currentIndex) {
      case 1:
        return const FuelScreen();
      case 2:
        return const GoldScreen();
      case 3:
        return const CurrencyScreen();
      default:
        return _homeBody(country, width);
    }
  }

  Widget _homeBody(CountryService country, double width) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          /// 🌍 COUNTRY SELECTOR (BLUR MODAL)
          InkWell(
            borderRadius: BorderRadius.circular(14),
            onTap: () {
              Navigator.of(context).push(
                PageRouteBuilder(
                  opaque: false,
                  barrierColor: Colors.black.withOpacity(0.3),
                  pageBuilder: (_, __, ___) {
                    return BackdropFilter(
                      filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                      child: const CountryListScreen(),
                    );
                  },
                  transitionsBuilder: (_, anim, __, child) {
                    return FadeTransition(opacity: anim, child: child);
                  },
                ),
              );
            },
            child: _countryCard(country),
          ),

          const SizedBox(height: 16),


          FutureBuilder<ExchangeRateData>(
            future: ExchangeRateService.getDailyChange(
              base: country.baseCurrency,
              target: country.currency,
            ),
            builder: (context, snapshot) {
              if (!snapshot.hasData) {
                return const BlurLoadingCard();
              }

              final data = snapshot.data!;
              return ExchangeRateCard(
                title:
                "${country.baseCurrency} → ${country.currency} Exchange Rate",
                rate: data.currentRate,
                change: data.changeAmount,
                percent: data.changePercentage,
                isPositive: data.changeAmount >= 0,
                currency: country.currency,
              );
            },
          ),

          SizedBox(height: width * 0.08),

          /// 📊 MARKET OVERVIEW
          _sectionHeader(width),

          const SizedBox(height: 16),

          /// ⛽ FUEL + GOLD
          FutureBuilder<List<FuelModel>>(
            future: FuelService.getFuelPrices(country.countryName),
            builder: (context, snapshot) {
              if (!snapshot.hasData) {
                return Column(
                  children: const [
                    BlurLoadingCard(height: 140),
                    SizedBox(height: 12),
                    BlurLoadingCard(height: 140),
                  ],
                );
              }

              final fuels = snapshot.data!;

              FuelModel find(String type, String unit) =>
                  fuels.firstWhere(
                        (f) => f.type == type,
                    orElse: () => FuelModel(
                      type: type,
                      name: 'N/A',
                      price: 0,
                      change: 0,
                      percent: 0,
                      unit: unit,
                    ),
                  );

              return Column(
                children: [
                  FuelCard(
                    fuel: find('petrol', 'L'),
                    currency: country.currency,
                    unit: 'L',
                    showHistory: false,
                    onTap: () => setState(() => _currentIndex = 1),
                  ),
                  FuelCard(
                    fuel: find('diesel', 'L'),
                    currency: country.currency,
                    unit: 'L',
                    showHistory: false,
                    onTap: () => setState(() => _currentIndex = 1),
                  ),
                  FuelCard(
                    fuel: find('lpg', 'kg'),
                    currency: country.currency,
                    unit: 'kg',
                    showHistory: false,
                    onTap: () => setState(() => _currentIndex = 1),
                  ),
                  FuelCard(
                    fuel: find('gold', 'oz'),
                    currency: country.currency,
                    unit: find('gold', 'oz').unit,
                    showHistory: false,
                    onTap: () => setState(() => _currentIndex = 2),
                  ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _countryCard(CountryService country) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Row(
        children: [
          const Icon(Icons.public, size: 20),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              country.countryName,
              style: const TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          Text(
            country.currency,
            style: TextStyle(
              fontSize: 13,
              color: Colors.grey.shade600,
            ),
          ),
          const SizedBox(width: 8),
          const Icon(Icons.chevron_right, color: Colors.grey),
        ],
      ),
    );
  }

  Widget _sectionHeader(double width) {
    return Row(
      children: [
        Container(
          width: 4,
          height: width < 360 ? 38 : 44,
          decoration: BoxDecoration(
            color: const Color(0xFF00B14F),
            borderRadius: BorderRadius.circular(4),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Market Overview",
                style: TextStyle(
                  fontSize: width < 360 ? 17 : 19,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                "Tap any card to view detailed price information",
                style: TextStyle(
                  fontSize: width < 360 ? 12 : 13,
                  color: Colors.grey.shade600,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
