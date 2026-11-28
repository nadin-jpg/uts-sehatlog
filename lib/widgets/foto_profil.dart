import 'package:flutter/material.dart';

import '../core/data_diri.dart';
import '../core/tema.dart';

/// Foto profil dari assets. Kalau file belum ada, tampil ikon orang.
class FotoProfil extends StatelessWidget {
  final double ukuran;

  const FotoProfil({super.key, this.ukuran = 80});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: ukuran,
      height: ukuran,
      padding: const EdgeInsets.all(3),
      decoration: const BoxDecoration(
        shape: BoxShape.circle,
        gradient: LinearGradient(colors: [Warna.aksen, Colors.white]),
      ),
      child: ClipOval(
        child: Image.asset(
          Diri.fotoAsset,
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) {
            return Container(
              color: Warna.mintMuda,
              child: Icon(
                Icons.person_rounded,
                size: ukuran * 0.6,
                color: Warna.primer,
              ),
            );
          },
        ),
      ),
    );
  }
}
