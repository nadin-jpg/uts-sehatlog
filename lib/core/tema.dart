import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

// Palet warna SehatLog (tulis kode HEX ini di laporan)
//   Primary   : #0B8F5A  (hijau kesehatan)
//   Secondary : #0A4D3C  (hijau pinus gelap)
//   Accent    : #F4A93A  (amber botol obat)
class Warna {
  Warna._();

  static const Color primer = Color(0xFF0B8F5A);
  static const Color sekunder = Color(0xFF0A4D3C);
  static const Color aksen = Color(0xFFF4A93A);

  static const Color latar = Color(0xFFF2F8F5);
  static const Color tinta = Color(0xFF10261F);
  static const Color redup = Color(0xFF6B7F77);
  static const Color garis = Color(0xFFDCEBE3);
  static const Color mintMuda = Color(0xFFE0F2E9);

  static const Color bahaya = Color(0xFFD64545);
  static const Color info = Color(0xFF2E86C1);
  static const Color ungu = Color(0xFF7D5BA6);
}

class Tema {
  Tema._();

  static const LinearGradient gradienHijau = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Warna.sekunder, Warna.primer],
  );

  static List<BoxShadow> bayangan() {
    return [
      BoxShadow(
        color: Warna.sekunder.withValues(alpha: 0.08),
        blurRadius: 16,
        offset: const Offset(0, 6),
      ),
    ];
  }

  static ThemeData terang() {
    final dasar = ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: Warna.primer,
        primary: Warna.primer,
        secondary: Warna.sekunder,
        tertiary: Warna.aksen,
      ),
      scaffoldBackgroundColor: Warna.latar,
    );
    return dasar.copyWith(
      textTheme: GoogleFonts.nunitoTextTheme(
        dasar.textTheme,
      ).apply(bodyColor: Warna.tinta, displayColor: Warna.tinta),
    );
  }
}
