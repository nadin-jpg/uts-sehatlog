import 'package:flutter/material.dart';

import '../core/tema.dart';
import '../core/transisi.dart';
import '../data/data_dummy.dart';
import '../data/model.dart';
import '../widgets/komponen.dart';
import '../widgets/kerangka_halaman.dart';

class AktivitasTab extends StatelessWidget {
  const AktivitasTab({super.key});

  List<Widget> _susun() {
    final hasil = <Widget>[];
    String kelompokTerakhir = '';
    for (int i = 0; i < daftarAktivitas.length; i++) {
      final a = daftarAktivitas[i];
      if (a.kelompok != kelompokTerakhir) {
        kelompokTerakhir = a.kelompok;
        hasil.add(
          Padding(
            padding: EdgeInsets.only(top: i == 0 ? 0 : 8, bottom: 12),
            child: Text(
              a.kelompok.toUpperCase(),
              style: const TextStyle(
                color: Warna.redup,
                fontSize: 12,
                letterSpacing: 1.4,
                fontWeight: FontWeight.w900,
              ),
            ),
          ),
        );
      }
      final akhir =
          i == daftarAktivitas.length - 1 ||
          daftarAktivitas[i + 1].kelompok != a.kelompok;
      hasil.add(
        Muncul(
          urutan: i,
          child: _BarisTimeline(item: a, akhir: akhir),
        ),
      );
    }
    return hasil;
  }

  @override
  Widget build(BuildContext context) {
    return KerangkaHalaman(
      judul: 'Aktivitas',
      subjudul: 'Riwayat kegiatan sehatmu',
      ikon: Icons.timeline_rounded,
      tampilKembali: false,
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 20, 20, 24),
        children: _susun(),
      ),
    );
  }
}

class _BarisTimeline extends StatelessWidget {
  final Aktivitas item;
  final bool akhir;

  const _BarisTimeline({required this.item, required this.akhir});

  @override
  Widget build(BuildContext context) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(
            width: 38,
            child: Column(
              children: [
                Container(
                  width: 38,
                  height: 38,
                  decoration: BoxDecoration(
                    color: item.warna.withValues(alpha: 0.15),
                    shape: BoxShape.circle,
                    border: Border.all(color: item.warna, width: 1.6),
                  ),
                  child: Icon(item.ikon, size: 19, color: item.warna),
                ),
                if (!akhir)
                  Expanded(child: Container(width: 2, color: Warna.garis)),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: KartuPutih(
                margin: EdgeInsets.zero,
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            item.judul,
                            style: const TextStyle(
                              fontWeight: FontWeight.w900,
                              fontSize: 14.5,
                            ),
                          ),
                        ),
                        Text(
                          item.waktu,
                          style: const TextStyle(
                            color: Warna.redup,
                            fontSize: 11.5,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 3),
                    Text(
                      item.keterangan,
                      style: const TextStyle(
                        color: Warna.redup,
                        fontSize: 12.5,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
