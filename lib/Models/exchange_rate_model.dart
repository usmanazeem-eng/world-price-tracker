class ExchangeRateData {
  final double currentRate;
  final double changeAmount;
  final double changePercentage;
  final DateTime lastUpdated;

  ExchangeRateData({
    required this.currentRate,
    required this.changeAmount,
    required this.changePercentage,
    required this.lastUpdated,
  });
}
