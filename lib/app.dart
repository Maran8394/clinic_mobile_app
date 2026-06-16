import 'package:flutter/material.dart';

import 'screens/app_flow.dart';

class ClinicMobileApp extends StatelessWidget {
  const ClinicMobileApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Q-Urus Mobile',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        fontFamily: 'Outfit',
        scaffoldBackgroundColor: const Color(0xFFF8FAFC),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF0EA5E9),
          primary: const Color(0xFF0EA5E9),
          secondary: const Color(0xFF0369A1),
          surface: Colors.white,
        ),
      ),
      home: const AppFlow(),
    );
  }
}
