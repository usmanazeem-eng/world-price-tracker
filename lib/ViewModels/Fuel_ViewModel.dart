import 'package:flutter/material.dart';
import '../Models/Fuel_Model/Fuel_Model.dart';
import '../Services/Core/Fuel_Service/Fuel_Service.dart';

class FuelViewModel extends ChangeNotifier {
  List<FuelModel> _fuelPrices = [];
  List<FuelModel> _goldPrices = [];
  bool _isLoading = false;
  String _error = '';

  List<FuelModel> get fuelPrices => _fuelPrices;
  List<FuelModel> get goldPrices => _goldPrices;
  bool get isLoading => _isLoading;
  String get error => _error;

  Future<void> loadPrices(String countryName) async {
    _isLoading = true;
    _error = '';
    notifyListeners();

    try {
      final allPrices = await FuelService.getFuelPrices(countryName);
      _fuelPrices = allPrices.where((f) => f.type != 'gold').toList();
      _goldPrices = allPrices.where((f) => f.type == 'gold').toList();
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
