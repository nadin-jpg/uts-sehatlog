import 'package:flutter/material.dart';

import '../../core/tema.dart';
import '../../core/transisi.dart';
import '../../data/data_dummy.dart';
import '../../widgets/kerangka_halaman.dart';
import '../../widgets/komponen.dart';

class JadwalPage extends StatelessWidget {
  const JadwalPage({super.key});

  @override
  Widget build(BuildContext context) {
    final hariIni = DateTime.now().weekday - 1;
    final awal = hariIni > 5 ? 0 : hariIni;

    return DefaultTabController(
      length: hariPraktik.length,
      initialIndex: awal,
      child: KerangkaHalaman(
        judul: 'Jadwal',
        subjudul: 'Praktik dokter Senin sampai Sabtu',
        ikon: Icons.event_note_rounded,
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(14, 16, 14, 4),
              child: TabBar(
                isScrollable: true,
                tabAlignment: TabAlignment.start,
                dividerColor: Colors.transparent,
                indicatorSize: TabBarIndicatorSize.tab,
                indicator: BoxDecoration(
                  color: Warna.primer,
                  borderRadius: BorderRadius.circular(22),
                ),
                labelColor: Colors.white,
                unselectedLabelColor: Warna.redup,
                labelStyle: const TextStyle(fontWeight: FontWeight.w900),
                labelPadding: const EdgeInsets.symmetric(horizontal: 18),
                tabs: [
                  for (final h in hariPraktik)
                    Tab(
                      height: 38,
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(h),
                          const SizedBox(width: 6),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 6,
                              vertical: 1,
                            ),
                            decoration: BoxDecoration(
                              color: Warna.aksen,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Text(
                              '${daftarJadwal.where((j) => j.hari == h).length}',
                              style: const TextStyle(
                                color: Warna.sekunder,
                                fontSize: 11,
                                fontWeight: FontWeight.w900,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                ],
              ),
            ),
            Expanded(
              child: TabBarView(
                children: [for (final h in hariPraktik) _DaftarHari(hari: h)],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _DaftarHari extends StatelessWidget {
  final String hari;

  const _DaftarHari({required this.hari});

  @override
  Widget build(BuildContext context) {
    final daftar = daftarJadwal.where((j) => j.hari == hari).toList();
    if (daftar.isEmpty) {
      return const DataKosong(
        teks: 'Tidak ada praktik dokter.\nKlinik libur hari ini.',
        ikon: Icons.event_busy_rounded,
      );
    }
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
      children: [
        for (int i = 0; i < daftar.length; i++)
          Muncul(
            urutan: i,
            child: KartuPutih(
              padding: const EdgeInsets.all(14),
              child: Row(
                children: [
                  Container(
                    width: 64,
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    decoration: BoxDecoration(
                      color: Warna.mintMuda,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Column(
                      children: [
                        Text(
                          daftar[i].mulai,
                          style: const TextStyle(
                            color: Warna.primer,
                            fontWeight: FontWeight.w900,
                            fontSize: 15,
                          ),
                        ),
                        const Icon(
                          Icons.arrow_downward_rounded,
                          size: 14,
                          color: Warna.redup,
                        ),
                        Text(
                          daftar[i].selesai,
                          style: const TextStyle(
                            color: Warna.redup,
                            fontSize: 12.5,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          dokterByKode(daftar[i].kode).nama,
                          style: const TextStyle(
                            fontWeight: FontWeight.w900,
                            fontSize: 15,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Row(
                          children: [
                            const Icon(
                              Icons.place_rounded,
                              size: 15,
                              color: Warna.aksen,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              daftar[i].ruang,
                              style: const TextStyle(
                                color: Warna.redup,
                                fontSize: 12.5,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 2),
                        Row(
                          children: [
                            const Icon(
                              Icons.person_rounded,
                              size: 15,
                              color: Warna.aksen,
                            ),
                            const SizedBox(width: 4),
                            Expanded(
                              child: Text(
                                dokterByKode(daftar[i].kode).spesialis,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  color: Warna.redup,
                                  fontSize: 12.5,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
      ],
    );
  }
}
