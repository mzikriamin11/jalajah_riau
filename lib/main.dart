import 'package:flutter/material.dart';

import 'screens/home_screen.dart';

void main() {
  runApp(const JelajahRiauApp());
}

/// Widget root aplikasi Jelajah Riau.
class JelajahRiauApp extends StatelessWidget {
  const JelajahRiauApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Jelajah Riau',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
      ),
      home: const HomeScreen(),
    );
  }
}
