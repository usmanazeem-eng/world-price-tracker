import 'dart:convert';
import 'dart:math';
import 'package:http/http.dart' as http;
import '../../../Models/Fuel_Model/Fuel_Model.dart';

class FuelService {
  // Base Data for Fuel
  static const Map<String, Map<String, dynamic>> _fuelData = {
    "Pakistan": {
      "petrol": 263.45,
      "diesel": 265.65,
      "lpg": 232.00,
      "unit": "L",
      "lpg_unit": "kg",
    },
    "India": {
      "petrol": 96.72,
      "diesel": 89.62,
      "lpg": 103.0,
      "unit": "L",
      "lpg_unit": "kg",
    },
    "United States": {
      "petrol": 3.45,
      "diesel": 4.10,
      "lpg": 2.50,
      "unit": "gal",
      "lpg_unit": "gal",
    },
  };

  /// Fetches Gold price in base currency (USD) and converts to target currency
  static Future<double> _fetchOnlineGoldPrice(String targetCurrency) async {
    try {
      final response = await http.get(
        Uri.parse('https://latest.currency-api.pages.dev/v1/currencies/usd.json'),
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final double usdToTarget = (data['usd'][targetCurrency.toLowerCase()] as num).toDouble();
        final double goldInUsd = 1 / (data['usd']['xau'] as num).toDouble();
        return goldInUsd * usdToTarget;
      }
    } catch (e) {
      print("Error fetching gold price: $e");
    }
    return 0.0;
  }

  static Future<List<FuelModel>> getFuelPrices(String countryName) async {
    await Future.delayed(const Duration(milliseconds: 300));

    final countryFuel = _fuelData[countryName] ?? _fuelData["United States"]!;
    
    String currencyCode = "usd";
    if (countryName == "Pakistan") currencyCode = "pkr";
    else if (countryName == "India") currencyCode = "inr";
    
    double goldPriceOunce = await _fetchOnlineGoldPrice(currencyCode);
    
    // Fallback logic
    if (goldPriceOunce == 0) {
      if (countryName == "Pakistan") goldPriceOunce = 580000;
      else if (countryName == "India") goldPriceOunce = 225000;
      else goldPriceOunce = 2050;
    }

    final double pricePerGram = goldPriceOunce / 31.1035;
    final double tolaPrice = pricePerGram * 11.6638;
    final double gram10Price = pricePerGram * 10;

    final today = DateTime.now();

    FuelModel createFuel(String type, String name, String unit, double base) {
      final seed = today.day + type.hashCode;
      final random = Random(seed);
      double change = (random.nextDouble() * 2 - 1) * (base * 0.01);
      
      return FuelModel(
        type: type,
        name: name,
        price: base + change,
        change: change,
        percent: (change / base) * 100,
        unit: unit,
      );
    }

    List<FuelModel> results = [
      createFuel('petrol', countryName == "Pakistan" ? 'Super Gasoline' : 'Regular', countryFuel["unit"], (countryFuel["petrol"] as num).toDouble()),
      createFuel('diesel', countryName == "Pakistan" ? 'High-Speed Diesel' : 'Diesel', countryFuel["unit"], (countryFuel["diesel"] as num).toDouble()),
      createFuel('lpg', 'LPG', countryFuel["lpg_unit"], (countryFuel["lpg"] as num).toDouble()),
    ];

    if (countryName == "Pakistan") {
      results.add(FuelModel(type: 'gold', name: 'Gold (24K Tola)', price: tolaPrice, change: 0, percent: 0, unit: 'tola'));
      results.add(FuelModel(type: 'gold', name: 'Gold (24K 10g)', price: gram10Price, change: 0, percent: 0, unit: '10g'));
    } else if (countryName == "India") {
      results.add(FuelModel(type: 'gold', name: 'Gold (24K 10g)', price: gram10Price, change: 0, percent: 0, unit: '10g'));
      results.add(FuelModel(type: 'gold', name: 'Gold (24K 1g)', price: pricePerGram, change: 0, percent: 0, unit: 'g'));
    } else {
      results.add(FuelModel(type: 'gold', name: 'Gold (Ounce)', price: goldPriceOunce, change: 0, percent: 0, unit: 'oz'));
    }

    return results;
  }

  static List<double> history(String type, int days, double currentPrice) {
    final random = Random();
    return List.generate(days, (i) {
      double volatility = currentPrice * 0.02;
      return currentPrice + (random.nextDouble() * volatility * 2 - volatility);
    });
  }
}
