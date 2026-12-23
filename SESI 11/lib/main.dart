import 'package:flutter/material.dart';
import 'ui/kategori/kategori_screen.dart';

void main() {
  runApp(const NusaKuisApp());
}

class NusaKuisApp extends StatelessWidget {
  const NusaKuisApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'NusaKuis',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.blue,
        ),
        scaffoldBackgroundColor: const Color(0xFFF5F7FB),
      ),
      home: const KategoriScreen(),
    );
  }
}