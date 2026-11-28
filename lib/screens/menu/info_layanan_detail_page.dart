import 'package:flutter/material.dart';

import '../../core/tema.dart';
import '../../core/transisi.dart';
import '../../data/data_dummy.dart';
import '../../data/model.dart';
import '../../widgets/kerangka_halaman.dart';
import '../../widgets/komponen.dart';

class InfoLayananDetailPage extends StatelessWidget {
  final InfoLayanan item;

  const InfoLayananDetailPage({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return KerangkaHalaman(
      judul: 'Detail Informasi',
      subjudul: item.kategori,
      ikon: Icons.campaign_rounded,
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 22, 20, 28),
        children: [
          Muncul(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    LabelChip(
                      teks: item.kategori,
                      warna: warnaKategori(item.kategori),
                    ),
                    const SizedBox(width: 8),
                    LabelChip(
                      teks: item.tanggal,
                      warna: Warna.redup,
                      ikon: Icons.calendar_today_rounded,
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                Text(
                  item.judul,
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w900,
                    height: 1.3,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          Muncul(
            urutan: 1,
            child: KartuPutih(
              child: Text(
                item.isi,
                style: const TextStyle(height: 1.65, fontSize: 14),
              ),
            ),
          ),
          const SizedBox(height: 6),
          Muncul(
            urutan: 2,
            child: Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: Warna.mintMuda,
                borderRadius: BorderRadius.circular(18),
              ),
              child: const Row(
                children: [
                  Icon(Icons.info_rounded, color: Warna.primer),
                  SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      'Tanyakan ke petugas loket jika ada pertanyaan.',
                      style: TextStyle(fontSize: 12.5),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
