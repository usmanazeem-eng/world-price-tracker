import 'package:flutter/material.dart';

class CountryService extends ChangeNotifier {
  String countryName = "Pakistan";
  String currency = "PKR";


  String baseCurrency = "USD";

  void changeCountry({
    required String name,
    required String currencyCode,
  }) {
    countryName = name;
    currency = currencyCode.isEmpty ? "USD" : currencyCode;
    notifyListeners();
  }

  void changeBaseCurrency(String newBase) {
    baseCurrency = newBase;
    notifyListeners();
  }
}
