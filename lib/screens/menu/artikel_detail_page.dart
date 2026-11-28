import 'package:flutter/material.dart';

import '../../core/tema.dart';
import '../../core/transisi.dart';
import '../../data/model.dart';
import '../../widgets/kerangka_halaman.dart';
import '../../widgets/komponen.dart';
import 'artikel_page.dart';

class ArtikelDetailPage extends StatelessWidget {
  final Artikel artikel;

  const ArtikelDetailPage({super.key, required this.artikel});

  @override
  Widget build(BuildContext context) {
    final warna = warnaArtikel(artikel.kategori);
    return KerangkaHalaman(
      judul: 'Detail Artikel',
      subjudul: artikel.kategori,
      ikon: Icons.article_rounded,
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 22, 20, 28),
        children: [
          Muncul(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    LabelChip(teks: artikel.kategori, warna: warna),
                    const SizedBox(width: 8),
                    LabelChip(
                      teks: artikel.tanggal,
                      warna: Warna.redup,
                      ikon: Icons.calendar_today_rounded,
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                Text(
                  artikel.judul,
                  style: const TextStyle(
                    fontSize: 21,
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
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
              child: Column(
                children: [
                  BarisData(
                    ikon: Icons.person_rounded,
                    label: 'Penulis',
                    nilai: artikel.penulis,
                  ),
                  const Divider(height: 1, color: Warna.garis),
                  BarisData(
                    ikon: Icons.menu_book_rounded,
                    label: 'Sumber',
                    nilai: artikel.sumber,
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 8),
          const JudulBagian(judul: 'Isi Artikel'),
          Muncul(
            urutan: 2,
            child: KartuPutih(
              child: Text(
                artikel.isi,
                style: const TextStyle(height: 1.6, fontSize: 13.5),
              ),
            ),
          ),
          const SizedBox(height: 6),
          SizedBox(
            height: 52,
            child: OutlinedButton.icon(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Artikel disimpan ke daftar baca'),
                  ),
                );
              },
              icon: const Icon(Icons.bookmark_add_rounded),
              label: const Text(
                'Simpan artikel',
                style: TextStyle(fontWeight: FontWeight.w800),
              ),
              style: OutlinedButton.styleFrom(
                foregroundColor: Warna.primer,
                side: const BorderSide(color: Warna.primer),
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
