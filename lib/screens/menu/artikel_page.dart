import 'package:flutter/material.dart';

import '../../core/tema.dart';
import '../../core/transisi.dart';
import '../../data/data_dummy.dart';
import '../../widgets/kerangka_halaman.dart';
import '../../widgets/komponen.dart';
import 'artikel_detail_page.dart';

Color warnaArtikel(String kategori) {
  switch (kategori) {
    case 'Gizi':
      return Warna.aksen;
    case 'Penyakit Menular':
      return Warna.bahaya;
    case 'Ibu dan Anak':
      return Warna.ungu;
    case 'Kesehatan Jiwa':
      return Warna.info;
    default:
      return Warna.primer;
  }
}

class ArtikelPage extends StatefulWidget {
  const ArtikelPage({super.key});

  @override
  State<ArtikelPage> createState() => _ArtikelPageState();
}

class _ArtikelPageState extends State<ArtikelPage> {
  String _pilih = 'Semua';
  String _kata = '';

  @override
  Widget build(BuildContext context) {
    final q = _kata.toLowerCase();
    final hasil = daftarArtikel.where((j) {
      final cocokKategori = _pilih == 'Semua' || j.kategori == _pilih;
      final cocokKata =
          j.judul.toLowerCase().contains(q) ||
          j.penulis.toLowerCase().contains(q);
      return cocokKategori && cocokKata;
    }).toList();

    return KerangkaHalaman(
      judul: 'Artikel',
      subjudul: '${daftarArtikel.length} artikel kesehatan',
      ikon: Icons.article_rounded,
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 18, 20, 0),
            child: TextField(
              onChanged: (v) {
                setState(() {
                  _kata = v.trim();
                });
              },
              decoration: hiasPencarian('Cari judul atau penulis artikel...'),
            ),
          ),
          SizedBox(
            height: 62,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.fromLTRB(20, 14, 20, 8),
              children: [
                for (final k in kategoriArtikel)
                  Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: GestureDetector(
                      onTap: () {
                        setState(() {
                          _pilih = k;
                        });
                      },
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 220),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 8,
                        ),
                        decoration: BoxDecoration(
                          color: _pilih == k ? Warna.primer : Colors.white,
                          borderRadius: BorderRadius.circular(22),
                          border: Border.all(
                            color: _pilih == k ? Warna.primer : Warna.garis,
                          ),
                        ),
                        child: Text(
                          k,
                          style: TextStyle(
                            color: _pilih == k ? Colors.white : Warna.tinta,
                            fontWeight: FontWeight.w800,
                            fontSize: 13,
                          ),
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
          Expanded(
            child: hasil.isEmpty
                ? const DataKosong(teks: 'Belum ada artikel di kategori ini.')
                : ListView(
                    padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
                    children: [
                      for (int i = 0; i < hasil.length; i++)
                        Muncul(
                          urutan: i,
                          child: KartuPutih(
                            onTap: () {
                              Navigator.push(
                                context,
                                rute(ArtikelDetailPage(artikel: hasil[i])),
                              );
                            },
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    LabelChip(
                                      teks: hasil[i].kategori,
                                      warna: warnaArtikel(hasil[i].kategori),
                                    ),
                                    const Spacer(),
                                    Text(
                                      hasil[i].tanggal,
                                      style: const TextStyle(
                                        color: Warna.redup,
                                        fontWeight: FontWeight.w800,
                                        fontSize: 12.5,
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 10),
                                Text(
                                  hasil[i].judul,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w900,
                                    fontSize: 15,
                                    height: 1.3,
                                  ),
                                ),
                                const SizedBox(height: 6),
                                Text(
                                  hasil[i].penulis,
                                  style: const TextStyle(
                                    color: Warna.redup,
                                    fontSize: 12.5,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                    ],
                  ),
          ),
        ],
      ),
    );
  }
}
