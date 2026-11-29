import 'package:flutter/material.dart';

import '../core/tema.dart';

/// Kartu putih bersudut membulat dengan bayangan hijau tipis.
class KartuPutih extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry padding;
  final VoidCallback? onTap;
  final EdgeInsetsGeometry margin;

  const KartuPutih({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(16),
    this.onTap,
    this.margin = const EdgeInsets.only(bottom: 12),
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: margin,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(22),
        boxShadow: Tema.bayangan(),
      ),
      child: Material(
        color: Colors.white,
        clipBehavior: Clip.antiAlias,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(22),
          side: const BorderSide(color: Warna.garis),
        ),
        child: InkWell(
          onTap: onTap,
          child: Padding(padding: padding, child: child),
        ),
      ),
    );
  }
}

/// Label kecil berwarna (kategori, status, dll).
class LabelChip extends StatelessWidget {
  final String teks;
  final Color warna;
  final IconData? ikon;

  const LabelChip({
    super.key,
    required this.teks,
    required this.warna,
    this.ikon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: warna.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (ikon != null) ...[
            Icon(ikon, size: 13, color: warna),
            const SizedBox(width: 4),
          ],
          Text(
            teks,
            style: TextStyle(
              fontSize: 11.5,
              fontWeight: FontWeight.w800,
              color: warna,
            ),
          ),
        ],
      ),
    );
  }
}

/// Judul bagian + tombol aksi opsional di kanan.
class JudulBagian extends StatelessWidget {
  final String judul;
  final String? aksi;
  final VoidCallback? onAksi;

  const JudulBagian({super.key, required this.judul, this.aksi, this.onAksi});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          Container(
            width: 5,
            height: 20,
            decoration: BoxDecoration(
              color: Warna.aksen,
              borderRadius: BorderRadius.circular(4),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              judul,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
            ),
          ),
          if (aksi != null)
            GestureDetector(
              onTap: onAksi,
              child: Text(
                aksi!,
                style: const TextStyle(
                  color: Warna.primer,
                  fontWeight: FontWeight.w800,
                  fontSize: 13,
                ),
              ),
            ),
        ],
      ),
    );
  }
}

/// Tampilan kosong (tidak ada data).
class DataKosong extends StatelessWidget {
  final String teks;
  final IconData ikon;

  const DataKosong({
    super.key,
    required this.teks,
    this.ikon = Icons.inbox_rounded,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(ikon, size: 56, color: Warna.garis),
            const SizedBox(height: 12),
            Text(
              teks,
              textAlign: TextAlign.center,
              style: const TextStyle(color: Warna.redup, fontSize: 14),
            ),
          ],
        ),
      ),
    );
  }
}

/// Lingkaran ikon berwarna.
class IkonBulat extends StatelessWidget {
  final IconData ikon;
  final Color warna;
  final double ukuran;

  const IkonBulat({
    super.key,
    required this.ikon,
    required this.warna,
    this.ukuran = 44,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: ukuran,
      height: ukuran,
      decoration: BoxDecoration(
        color: warna.withValues(alpha: 0.13),
        borderRadius: BorderRadius.circular(ukuran * 0.34),
      ),
      child: Icon(ikon, color: warna, size: ukuran * 0.5),
    );
  }
}

/// Warna untuk status skor kesehatan.
Color warnaStatus(String status) {
  switch (status) {
    case 'Optimal':
      return Warna.primer;
    case 'Baik':
      return Warna.info;
    case 'Waspada':
      return Warna.aksen;
    default:
      return Warna.bahaya;
  }
}

/// Satu baris "label : nilai" untuk halaman profil dan biodata.
class BarisData extends StatelessWidget {
  final String label;
  final String nilai;
  final IconData? ikon;

  const BarisData({
    super.key,
    required this.label,
    required this.nilai,
    this.ikon,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 9),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (ikon != null) ...[
            Icon(ikon, size: 19, color: Warna.primer),
            const SizedBox(width: 10),
          ],
          SizedBox(
            width: 112,
            child: Text(
              label,
              style: const TextStyle(color: Warna.redup, fontSize: 13),
            ),
          ),
          Expanded(
            child: Text(
              nilai,
              style: const TextStyle(
                fontWeight: FontWeight.w800,
                fontSize: 13.5,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Chip pilihan (dipakai untuk filter kategori).
class ChipPilihan extends StatelessWidget {
  final String teks;
  final bool aktif;
  final VoidCallback onTap;

  const ChipPilihan({
    super.key,
    required this.teks,
    required this.aktif,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 220),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          decoration: BoxDecoration(
            color: aktif ? Warna.primer : Colors.white,
            borderRadius: BorderRadius.circular(22),
            border: Border.all(color: aktif ? Warna.primer : Warna.garis),
          ),
          child: Text(
            teks,
            style: TextStyle(
              color: aktif ? Colors.white : Warna.tinta,
              fontWeight: FontWeight.w800,
              fontSize: 13,
            ),
          ),
        ),
      ),
    );
  }
}

/// Dekorasi kolom pencarian bergaya SehatLog.
InputDecoration hiasPencarian(String petunjuk) {
  return InputDecoration(
    hintText: petunjuk,
    prefixIcon: const Icon(Icons.search_rounded, color: Warna.primer),
    filled: true,
    fillColor: Colors.white,
    contentPadding: const EdgeInsets.symmetric(vertical: 14),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(18),
      borderSide: const BorderSide(color: Warna.garis),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(18),
      borderSide: const BorderSide(color: Warna.primer, width: 1.6),
    ),
  );
}
