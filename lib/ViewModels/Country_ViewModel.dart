import 'package:flutter/material.dart';
import '../Models/country_model.dart';
import '../Services/Core/Country_api/Country_Api_Service.dart';

class CountryViewModel extends ChangeNotifier {
  List<CountryModel> _allCountries = [];
  List<CountryModel> _filteredCountries = [];
  bool _isLoading = false;
  String _error = '';

  List<CountryModel> get allCountries => _allCountries;
  List<CountryModel> get filteredCountries => _filteredCountries;
  bool get isLoading => _isLoading;
  String get error => _error;

  Future<void> loadCountries() async {
    _isLoading = true;
    _error = '';
    notifyListeners();

    try {
      _allCountries = await CountryApiService.fetchCountries();
      _filteredCountries = _allCountries;
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void searchCountries(String query) {
    if (query.isEmpty) {
      _filteredCountries = _allCountries;
    } else {
      _filteredCountries = _allCountries.where((c) {
        return c.name.toLowerCase().contains(query.toLowerCase()) ||
            c.currency.toLowerCase().contains(query.toLowerCase());
      }).toList();
    }
    notifyListeners();
  }
}
