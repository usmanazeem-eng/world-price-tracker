import 'package:flutter/material.dart';

class CountryService extends ChangeNotifier {
  String countryName = "Pakistan";
  String currency = "PKR";

  String baseCountryName = "United States";
  String baseCurrency = "USD";

  void changeCountry({required String name, required String currencyCode}) {
    countryName = name;
    currency = currencyCode;
    notifyListeners();
  }

  void changeBaseCountry({required String name, required String currencyCode}) {
    baseCountryName = name;
    baseCurrency = currencyCode;
    notifyListeners();
  }
}
