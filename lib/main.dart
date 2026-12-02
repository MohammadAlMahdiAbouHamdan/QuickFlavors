
import 'package:flutter/material.dart';
import 'home_screen.dart';

void main() {
  runApp(const QuickFlavorsApp());
}

class QuickFlavorsApp extends StatelessWidget {
  const QuickFlavorsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Quick Flavors',
      theme: ThemeData(
        primarySwatch: Colors.red,
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFFB71C1C)),
        useMaterial3: true,
      ),
      home: const Home(),
    );
  }
}