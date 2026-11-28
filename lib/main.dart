import 'package:flutter/material.dart';

import 'core/data_diri.dart';
import 'core/tema.dart';
import 'screens/splash_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: Diri.namaApp,
      debugShowCheckedModeBanner: false,
      theme: Tema.terang(),
      home: const SplashPage(),
    );
  }
}
