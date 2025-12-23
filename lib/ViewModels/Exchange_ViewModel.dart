import 'package:flutter/material.dart';
import '../Models/exchange_rate_model.dart';
import '../Services/Core/EXchange_Api/Exchange_Rate_Service.dart';

class ExchangeViewModel extends ChangeNotifier {
  ExchangeRateData? _exchangeRateData;
  bool _isLoading = false;
  String _error = '';

  ExchangeRateData? get exchangeRateData => _exchangeRateData;
  bool get isLoading => _isLoading;
  String get error => _error;

  Future<void> loadExchangeRate({required String base, required String target}) async {
    _isLoading = true;
    _error = '';
    notifyListeners();

    try {
      _exchangeRateData = await ExchangeRateService.getDailyChange(base: base, target: target);
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
