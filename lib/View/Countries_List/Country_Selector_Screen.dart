import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../Models/country_model.dart';
import '../../Services/Core/Country_api/Country_Api_Service.dart';
import '../../Services/Core/Country_api/Country_Service.dart';
import '../Home_Screen/Widgets/Cards/Blur..dart';
import 'Widgets/Sheet_Handle.dart';
import 'Widgets/Search_Field.dart';
import 'Widgets/Found_Text.dart';
import 'Widgets/Country_Tile.dart';

class CountryListScreen extends StatefulWidget {
  final void Function(CountryModel)? onCountrySelected;

  const CountryListScreen({super.key, this.onCountrySelected});

  @override
  State<CountryListScreen> createState() => _CountryListScreenState();
}

class _CountryListScreenState extends State<CountryListScreen>
    with SingleTickerProviderStateMixin {
  List<CountryModel> _all = [];
  List<CountryModel> _filtered = [];
  bool _loading = true;

  late AnimationController _controller;
  late Animation<double> _fade;
  late Animation<Offset> _slide;

  @override
  void initState() {
    super.initState();
    _loadCountries();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 280),
    );

    _fade = CurvedAnimation(parent: _controller, curve: Curves.easeOut);

    _slide = Tween<Offset>(
      begin: const Offset(0, 0.08),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));

    _controller.forward();
  }

  Future<void> _loadCountries() async {
    try {
      final data = await CountryApiService.fetchCountries();
      if (mounted) {
        setState(() {
          _all = data;
          _filtered = data;
          _loading = false;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() => _loading = false);
      }
    }
  }

  void _search(String query) {
    setState(() {
      _filtered = _all.where((c) {
        return c.name.toLowerCase().contains(query.toLowerCase()) ||
            c.currency.toLowerCase().contains(query.toLowerCase());
      }).toList();
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final selectedCountry = context.watch<CountryService>().countryName;

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Stack(
        children: [
          // 🌫 BLUR BACKGROUND (Home Screen Blur)
          GestureDetector(
            onTap: () => Navigator.pop(context),
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
              child: Container(color: Colors.black.withValues(alpha: 0.25)),
            ),
          ),

          // ⬆ Animated Bottom Sheet
          Align(
            alignment: Alignment.bottomCenter,
            child: FadeTransition(
              opacity: _fade,
              child: SlideTransition(
                position: _slide,
                child: Container(
                  height: MediaQuery.of(context).size.height * 0.85,
                  decoration: BoxDecoration(
                    color: _loading ? Colors.transparent : Colors.white,
                    borderRadius: const BorderRadius.vertical(
                      top: Radius.circular(24),
                    ),
                  ),
                  child: _loading
                      ? const ClipRRect(
                          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
                          child: BlurLoadingCard(isFullScreen: true, type: BlurType.countryList),
                        )
                      : Column(
                          children: [
                            const SheetHandle(),

                            // Search
                            SearchField(onChanged: _search),

                            const SizedBox(height: 8),

                            FoundText(count: _filtered.length),

                            const SizedBox(height: 12),

                            // List
                            Expanded(
                              child: ListView.builder(
                                padding: const EdgeInsets.only(bottom: 12),
                                itemCount: _filtered.length,
                                itemBuilder: (context, index) {
                                  final country = _filtered[index];
                                  final isSelected = country.name == selectedCountry;

                                  return CountryTile(
                                    country: country,
                                    isSelected: isSelected,
                                    onTap: () {
                                      if (widget.onCountrySelected != null) {
                                        widget.onCountrySelected!(country);
                                      } else {
                                        context.read<CountryService>().changeCountry(
                                              name: country.name,
                                              currencyCode: country.currency,
                                            );
                                      }
                                      Navigator.pop(context);
                                    },
                                  );
                                },
                              ),
                            ),
                          ],
                        ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
