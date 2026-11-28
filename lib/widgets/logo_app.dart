import 'package:flutter/material.dart';

import '../core/tema.dart';

/// Logo SehatLog: kapsul obat dua warna di dalam kotak hijau.
class LogoApp extends StatelessWidget {
  final double ukuran;
  final bool terang;

  const LogoApp({super.key, this.ukuran = 48, this.terang = false});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: ukuran,
      height: ukuran,
      decoration: BoxDecoration(
        gradient: terang ? null : Tema.gradienHijau,
        color: terang ? Colors.white.withValues(alpha: 0.18) : null,
        borderRadius: BorderRadius.circular(ukuran * 0.3),
        border: terang
            ? Border.all(color: Colors.white.withValues(alpha: 0.35))
            : null,
      ),
      child: Center(
        child: Transform.rotate(
          angle: -0.7,
          child: Container(
            width: ukuran * 0.62,
            height: ukuran * 0.28,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(ukuran * 0.14),
              // Dua warna dengan batas tegas di tengah (setengah putih, setengah amber)
              gradient: const LinearGradient(
                colors: [Colors.white, Colors.white, Warna.aksen, Warna.aksen],
                stops: [0.0, 0.5, 0.5, 1.0],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
