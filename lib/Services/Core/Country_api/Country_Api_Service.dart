import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../../Models/country_model.dart';

class CountryApiService {
  static Future<List<CountryModel>> fetchCountries() async {
    final url = Uri.parse(
      'https://restcountries.com/v3.1/all?fields=name,cca2,flag,currencies',
    );

    final response = await http.get(url);

    if (response.statusCode == 200) {
      final List data = json.decode(response.body);

      return data.map<CountryModel>((e) {
        String currencyCode = '';

        if (e['currencies'] != null &&
            e['currencies'] is Map &&
            (e['currencies'] as Map).isNotEmpty) {
          currencyCode = (e['currencies'] as Map).keys.first.toString();
        }

        return CountryModel(
          name: e['name']?['common']?.toString() ?? 'Unknown',
          code: e['cca2']?.toString() ?? '',
          flag: e['flag']?.toString() ?? '🏳️',
          currency: currencyCode,
        );
      }).toList();
    } else {
      throw Exception("API Error ${response.statusCode}");
    }
  }
}
