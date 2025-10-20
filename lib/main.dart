import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'calculator_view.dart';

void main() {
  runApp(const TigerNetApp());
}

class TigerNetApp extends StatelessWidget {
  const TigerNetApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Tiger Net',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.green),
        useMaterial3: true,
      ),
      home: const CalculatorView(),
    );
  }
}
