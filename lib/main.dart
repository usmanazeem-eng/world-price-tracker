import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'Services/Core/Country_api/Country_Service.dart';
import 'View/Splash_Screen/Splash_Screen.dart';
import 'ViewModels/Country_ViewModel.dart';
import 'ViewModels/Exchange_ViewModel.dart';
import 'ViewModels/Fuel_ViewModel.dart';
import 'View/Home_Screen/Home_Screen.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => CountryService()),
        ChangeNotifierProvider(create: (_) => CountryViewModel()),
        ChangeNotifierProvider(create: (_) => FuelViewModel()),
        ChangeNotifierProvider(create: (_) => ExchangeViewModel()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        fontFamily: 'Poppins',
        useMaterial3: true,
      ),
      // In lib/main.dart
      home: const SplashScreen(),
    );
  }
}
