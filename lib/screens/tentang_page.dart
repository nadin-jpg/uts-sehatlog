import 'package:flutter/material.dart';

import '../core/data_diri.dart';
import '../core/tema.dart';
import '../core/transisi.dart';
import '../widgets/foto_profil.dart';
import '../widgets/kerangka_halaman.dart';
import '../widgets/komponen.dart';
import '../widgets/logo_app.dart';

class TentangPage extends StatelessWidget {
  const TentangPage({super.key});

  @override
  Widget build(BuildContext context) {
    return KerangkaHalaman(
      judul: 'Biodata Aplikasi',
      subjudul: 'Tentang ${Diri.namaApp}',
      ikon: Icons.info_rounded,
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 22, 20, 28),
        children: [
          Muncul(
            child: Column(
              children: [
                const FotoProfil(ukuran: 124),
                const SizedBox(height: 12),
                const Text(
                  Diri.nama,
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.w900),
                ),
                const SizedBox(height: 2),
                const Text(
                  'NIM ${Diri.nim}',
                  style: TextStyle(color: Warna.redup),
                ),
              ],
            ),
          ),
          const SizedBox(height: 22),
          const JudulBagian(judul: 'Data Mahasiswa'),
          const Muncul(
            urutan: 1,
            child: KartuPutih(
              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 6),
              child: Column(
                children: [
                  BarisData(label: 'Nama lengkap', nilai: Diri.nama),
                  Divider(height: 1, color: Warna.garis),
                  BarisData(label: 'NIM', nilai: Diri.nim),
                  Divider(height: 1, color: Warna.garis),
                  BarisData(label: 'Program studi', nilai: Diri.prodi),
                  Divider(height: 1, color: Warna.garis),
                  BarisData(label: 'Kelas', nilai: Diri.kelas),
                  Divider(height: 1, color: Warna.garis),
                  BarisData(label: 'Email', nilai: Diri.email),
                  Divider(height: 1, color: Warna.garis),
                  BarisData(label: 'No. HP', nilai: Diri.noHp),
                ],
              ),
            ),
          ),
          const SizedBox(height: 14),
          const JudulBagian(judul: 'Tentang Aplikasi'),
          Muncul(
            urutan: 2,
            child: KartuPutih(
              child: Column(
                children: [
                  const Row(
                    children: [
                      LogoApp(ukuran: 54),
                      SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              Diri.namaApp,
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.w900,
                              ),
                            ),
                            Text(
                              Diri.slogan,
                              style: TextStyle(
                                color: Warna.redup,
                                fontSize: 12.5,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  const Divider(height: 1, color: Warna.garis),
                  const BarisData(label: 'Versi', nilai: Diri.versi),
                  const Divider(height: 1, color: Warna.garis),
                  const BarisData(label: 'Framework', nilai: Diri.framework),
                  const Divider(height: 1, color: Warna.garis),
                  const BarisData(
                    label: 'Font',
                    nilai: 'Nunito (Google Fonts)',
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 14),
          const JudulBagian(judul: 'Data Perkuliahan'),
          const Muncul(
            urutan: 3,
            child: KartuPutih(
              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 6),
              child: Column(
                children: [
                  BarisData(label: 'Mata kuliah', nilai: Diri.mataKuliahUjian),
                  Divider(height: 1, color: Warna.garis),
                  BarisData(label: 'Dosen pengampu', nilai: Diri.dosen),
                  Divider(height: 1, color: Warna.garis),
                  BarisData(label: 'Tahun akademik', nilai: Diri.tahunAkademik),
                ],
              ),
            ),
          ),
          const SizedBox(height: 14),
          const JudulBagian(judul: 'Tema Warna'),
          const Muncul(
            urutan: 4,
            child: Row(
              children: [
                _Swatch(nama: 'Primary', hex: '#0B8F5A', warna: Warna.primer),
                SizedBox(width: 10),
                _Swatch(
                  nama: 'Secondary',
                  hex: '#0A4D3C',
                  warna: Warna.sekunder,
                ),
                SizedBox(width: 10),
                _Swatch(nama: 'Accent', hex: '#F4A93A', warna: Warna.aksen),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Swatch extends StatelessWidget {
  final String nama;
  final String hex;
  final Color warna;

  const _Swatch({required this.nama, required this.hex, required this.warna});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: Warna.garis),
        ),
        child: Column(
          children: [
            Container(
              height: 44,
              decoration: BoxDecoration(
                color: warna,
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              nama,
              style: const TextStyle(
                fontWeight: FontWeight.w800,
                fontSize: 12.5,
              ),
            ),
            Text(
              hex,
              style: const TextStyle(color: Warna.redup, fontSize: 11.5),
            ),
          ],
        ),
      ),
    );
  }
}
