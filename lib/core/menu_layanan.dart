import 'package:flutter/material.dart';

import '../data/data_dummy.dart';
import '../screens/menu/artikel_page.dart';
import '../screens/menu/dokter_page.dart';
import '../screens/menu/hasil_cek_page.dart';
import '../screens/menu/info_layanan_page.dart';
import '../screens/menu/jadwal_page.dart';
import '../screens/menu/kebiasaan_page.dart';
import '../screens/menu/obat_page.dart';
import '../screens/menu/pengingat_page.dart';
import 'tema.dart';

/// Satu menu layanan: dipakai oleh grid Beranda dan halaman Lihat Semua.
class MenuLayanan {
  final String judul;
  final IconData ikon;
  final Color warna;
  final String Function() info;
  final Widget Function() buka;

  const MenuLayanan({
    required this.judul,
    required this.ikon,
    required this.warna,
    required this.info,
    required this.buka,
  });
}

final List<MenuLayanan> daftarMenu = [
  MenuLayanan(
    judul: 'Dokter',
    ikon: Icons.medical_services_rounded,
    warna: Warna.primer,
    info: () => '${daftarDokter.length} dokter',
    buka: () => const DokterPage(),
  ),
  MenuLayanan(
    judul: 'Hasil Cek',
    ikon: Icons.monitor_heart_rounded,
    warna: Warna.ungu,
    info: () => 'Skor ${hitungSkor().round()}',
    buka: () => const HasilCekPage(),
  ),
  MenuLayanan(
    judul: 'Info Obat',
    ikon: Icons.medication_rounded,
    warna: Warna.aksen,
    info: () => '${daftarObat.length} jenis obat',
    buka: () => const ObatPage(),
  ),
  MenuLayanan(
    judul: 'Artikel',
    ikon: Icons.article_rounded,
    warna: Warna.bahaya,
    info: () => '${daftarArtikel.length} artikel',
    buka: () => const ArtikelPage(),
  ),
  MenuLayanan(
    judul: 'Jadwal Praktik',
    ikon: Icons.event_note_rounded,
    warna: Warna.info,
    info: () => 'Senin sampai Sabtu',
    buka: () => const JadwalPage(),
  ),
  MenuLayanan(
    judul: 'Pengingat Obat',
    ikon: Icons.alarm_rounded,
    warna: Warna.sekunder,
    info: () {
      final sisa = daftarPengingat.where((p) => !p.selesai).length;
      return '$sisa belum diminum';
    },
    buka: () => const PengingatPage(),
  ),
  MenuLayanan(
    judul: 'Kebiasaan Sehat',
    ikon: Icons.self_improvement_rounded,
    warna: const Color(0xFF1B9AAA),
    info: () {
      double total = 0;
      for (final k in daftarKebiasaan) {
        total += k.persen;
      }
      final rata = daftarKebiasaan.isEmpty ? 0 : total / daftarKebiasaan.length;
      return 'Tercapai ${rata.round()}%';
    },
    buka: () => const KebiasaanPage(),
  ),
  MenuLayanan(
    judul: 'Info Layanan',
    ikon: Icons.campaign_rounded,
    warna: const Color(0xFFB5473D),
    info: () => '${daftarInfo.length} informasi',
    buka: () => const InfoLayananPage(),
  ),
];
