import 'package:flutter/material.dart';

import '../../core/tema.dart';
import '../../core/transisi.dart';
import '../../data/data_dummy.dart';
import '../../data/model.dart';
import '../../widgets/kerangka_halaman.dart';
import '../../widgets/komponen.dart';

class DokterDetailPage extends StatelessWidget {
  final Dokter dokter;

  const DokterDetailPage({super.key, required this.dokter});

  @override
  Widget build(BuildContext context) {
    final jadwal = daftarJadwal.where((j) => j.kode == dokter.kode).toList();

    return KerangkaHalaman(
      judul: dokter.nama,
      subjudul: 'Dokter ${dokter.spesialis}',
      ikon: Icons.medical_services_rounded,
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 20, 20, 28),
        children: [
          Muncul(
            child: Row(
              children: [
                _Info(
                  nilai: '${dokter.pengalaman}',
                  label: 'Tahun praktik',
                  warna: Warna.primer,
                ),
                const SizedBox(width: 10),
                _Info(
                  nilai: '${jadwal.length}',
                  label: 'Hari praktik',
                  warna: Warna.ungu,
                ),
                const SizedBox(width: 10),
                _Info(nilai: dokter.kode, label: 'Kode', warna: Warna.info),
              ],
            ),
          ),
          const SizedBox(height: 20),
          const JudulBagian(judul: 'Spesialisasi'),
          Muncul(
            urutan: 1,
            child: KartuPutih(
              child: Row(
                children: [
                  const IkonBulat(
                    ikon: Icons.local_hospital_rounded,
                    warna: Warna.primer,
                    ukuran: 48,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          dokter.spesialis,
                          style: const TextStyle(
                            fontWeight: FontWeight.w900,
                            fontSize: 15,
                          ),
                        ),
                        Text(
                          dokter.ruang,
                          style: const TextStyle(
                            color: Warna.redup,
                            fontSize: 12.5,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 8),
          const JudulBagian(judul: 'Tentang Dokter'),
          Muncul(
            urutan: 2,
            child: KartuPutih(
              child: Text(
                dokter.deskripsi,
                style: const TextStyle(height: 1.5, fontSize: 13.5),
              ),
            ),
          ),
          const SizedBox(height: 8),
          const JudulBagian(judul: 'Jadwal Praktik'),
          for (final j in jadwal)
            Muncul(
              urutan: 3,
              child: KartuPutih(
                padding: const EdgeInsets.all(14),
                child: Row(
                  children: [
                    const IkonBulat(
                      ikon: Icons.schedule_rounded,
                      warna: Warna.aksen,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            j.hari,
                            style: const TextStyle(
                              fontWeight: FontWeight.w900,
                              fontSize: 14.5,
                            ),
                          ),
                          Text(
                            '${j.mulai} - ${j.selesai} • ${j.ruang}',
                            style: const TextStyle(
                              color: Warna.redup,
                              fontSize: 12.5,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          const SizedBox(height: 6),
          SizedBox(
            height: 52,
            child: ElevatedButton.icon(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('Janji temu dengan ${dokter.nama} dibuat'),
                  ),
                );
              },
              icon: const Icon(Icons.event_available_rounded),
              label: const Text(
                'Buat janji temu',
                style: TextStyle(fontWeight: FontWeight.w800),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: Warna.primer,
                foregroundColor: Colors.white,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Info extends StatelessWidget {
  final String nilai;
  final String label;
  final Color warna;

  const _Info({required this.nilai, required this.label, required this.warna});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 16),
        decoration: BoxDecoration(
          color: warna.withValues(alpha: 0.11),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Column(
          children: [
            Text(
              nilai,
              style: TextStyle(
                color: warna,
                fontSize: 24,
                fontWeight: FontWeight.w900,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              label,
              style: const TextStyle(color: Warna.redup, fontSize: 12),
            ),
          ],
        ),
      ),
    );
  }
}
