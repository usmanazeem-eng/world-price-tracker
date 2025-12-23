import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:intl/intl.dart';
import '../../../Models/exchange_rate_model.dart';

class ExchangeRateService {
  static Future<ExchangeRateData> getDailyChange({
    required String base,
    required String target,
  }) async {
    try {
      final baseLower = base.toLowerCase();
      final targetLower = target.toLowerCase();


      final todayUrl = Uri.parse(
        'https://latest.currency-api.pages.dev/v1/currencies/$baseLower.json',
      );
      final responseToday = await http.get(todayUrl);

      if (responseToday.statusCode != 200) {
        throw Exception("Failed to load today's rate");
      }

      final dataToday = json.decode(responseToday.body);
      final double rateToday = (dataToday[baseLower][targetLower] as num)
          .toDouble();


      final yesterday = DateTime.now().subtract(const Duration(days: 1));
      final formattedDate = DateFormat('yyyy-MM-dd').format(yesterday);


      final yesterdayUrl = Uri.parse(
        'https://$formattedDate.currency-api.pages.dev/v1/currencies/$baseLower.json',
      );

      double rateYesterday = rateToday;

      try {
        final responseYesterday = await http.get(yesterdayUrl);
        if (responseYesterday.statusCode == 200) {
          final dataYesterday = json.decode(responseYesterday.body);
          rateYesterday = (dataYesterday[baseLower][targetLower] as num)
              .toDouble();
        }
      } catch (e) {
        print("Error fetching yesterday's rate: $e");

      }

      // 3. Calculate Change
      final difference = rateToday - rateYesterday;
      final percentage = (difference / rateYesterday) * 100;

      return ExchangeRateData(
        currentRate: rateToday,
        changeAmount: difference,
        changePercentage: percentage,
        lastUpdated: DateTime.now(),
      );
    } catch (e) {
      throw Exception("Failed to load exchange rate: $e");
    }
  }


  static Future<double> getRate({
    required String base,
    required String target,
  }) async {
    final data = await getDailyChange(base: base, target: target);
    return data.currentRate;
  }
}
