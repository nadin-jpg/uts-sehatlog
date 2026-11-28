import 'package:flutter/material.dart';

import '../data/model.dart';

/// Sampul kartu obat buatan sendiri (gradien + ikon), tanpa gambar eksternal.
class CoverObat extends StatelessWidget {
  final Obat obat;

  const CoverObat({super.key, required this.obat});

  @override
  Widget build(BuildContext context) {
    final gelap = Color.lerp(obat.warna, Colors.black, 0.35) ?? obat.warna;
    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [obat.warna, gelap],
        ),
        boxShadow: [
          BoxShadow(
            color: obat.warna.withValues(alpha: 0.35),
            blurRadius: 14,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Stack(
        fit: StackFit.expand,
        children: [
          Positioned(
            right: -20,
            bottom: -20,
            child: Icon(
              obat.ikon,
              size: 120,
              color: Colors.white.withValues(alpha: 0.14),
            ),
          ),
          Positioned(
            left: 16,
            top: 16,
            right: 12,
            child: Text(
              obat.kategori.toUpperCase(),
              style: const TextStyle(
                color: Colors.white70,
                fontSize: 10.5,
                fontWeight: FontWeight.w900,
                letterSpacing: 1.4,
              ),
            ),
          ),
          Center(child: Icon(obat.ikon, size: 52, color: Colors.white)),
          Positioned(
            left: 16,
            bottom: 14,
            right: 12,
            child: Text(
              obat.golongan,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                color: Colors.white70,
                fontSize: 11,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
