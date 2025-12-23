import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../Services/Core/Country_api/Country_Service.dart';
import '../../../ViewModels/Exchange_ViewModel.dart';
import '../Widgets/Cards/Blur..dart';
import '../Widgets/Custom_App_Bar.dart';
import 'Widgets/Country_Info_Card.dart';
import 'Widgets/Section_Header.dart';
import 'Widgets/Main_Exchange_Card.dart';
import 'Widgets/Quick_Converter.dart';
import 'Widgets/Error_State.dart';

class CurrencyScreen extends StatefulWidget {
  const CurrencyScreen({super.key});

  @override
  State<CurrencyScreen> createState() => _CurrencyScreenState();
}

class _CurrencyScreenState extends State<CurrencyScreen> {
  final TextEditingController _amountController = TextEditingController(text: "1");

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _loadData();
    });
  }

  void _loadData() {
    final country = Provider.of<CountryService>(context, listen: false);
    context.read<ExchangeViewModel>().loadExchangeRate(
          base: country.baseCurrency,
          target: country.currency,
        );
  }

  @override
  void dispose() {
    _amountController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final country = Provider.of<CountryService>(context);
    final isWeb = MediaQuery.of(context).size.width > 600;

    return Scaffold(
      backgroundColor: const Color(0xFFF9FAFB),
      appBar: CustomAppBar(
        title: "Currency Exchange",
        onRefresh: _loadData,
      ),
      body: Consumer<ExchangeViewModel>(
        builder: (context, viewModel, child) {
          if (viewModel.isLoading) {
            return const BlurLoadingCard(
              isFullScreen: true,
              type: BlurType.currency,
            );
          }

          if (viewModel.error.isNotEmpty) {
            return ErrorState(
              onRetry: _loadData,
              error: viewModel.error,
            );
          }

          final data = viewModel.exchangeRateData;
          if (data == null) {
            return const Center(child: Text("No data available"));
          }

          return SingleChildScrollView(
            padding: EdgeInsets.symmetric(
              horizontal: isWeb ? MediaQuery.of(context).size.width * 0.1 : 20,
              vertical: 20,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                CountryInfoCard(country: country),
                const SizedBox(height: 24),

                const SectionHeader(
                  title: "Market Exchange Rate",
                  icon: Icons.analytics_outlined,
                ),
                const SizedBox(height: 16),

                MainExchangeCard(country: country, data: data),
                const SizedBox(height: 32),

                const SectionHeader(
                  title: "Quick Converter",
                  icon: Icons.calculate_outlined,
                ),
                const SizedBox(height: 16),
                QuickConverter(
                  country: country,
                  rate: data.currentRate,
                  controller: _amountController,
                  onChanged: () => setState(() {}),
                ),
                const SizedBox(height: 40),
              ],
            ),
          );
        },
      ),
    );
  }
}
