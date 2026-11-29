import 'package:flutter/material.dart';

import '../../core/tema.dart';
import '../../core/transisi.dart';
import '../../data/data_dummy.dart';
import '../../widgets/cover_obat.dart';
import '../../widgets/kerangka_halaman.dart';
import '../../widgets/komponen.dart';
import 'obat_detail_page.dart';

class ObatPage extends StatefulWidget {
  const ObatPage({super.key});

  @override
  State<ObatPage> createState() => _ObatPageState();
}

class _ObatPageState extends State<ObatPage> {
  String _kata = '';
  String _kategori = 'Semua';

  @override
  Widget build(BuildContext context) {
    // Daftar kategori diambil otomatis dari data obat.
    final daftarKategori = <String>['Semua'];
    for (final o in daftarObat) {
      if (!daftarKategori.contains(o.kategori)) {
        daftarKategori.add(o.kategori);
      }
    }

    // Pencarian (nama) DAN filter kategori bekerja bersamaan.
    final q = _kata.toLowerCase();
    final hasil = daftarObat.where((o) {
      final cocokNama = o.nama.toLowerCase().contains(q);
      final cocokKategori = _kategori == 'Semua' || o.kategori == _kategori;
      return cocokNama && cocokKategori;
    }).toList();

    return KerangkaHalaman(
      judul: 'Info Obat',
      subjudul: '${daftarObat.length} jenis obat',
      ikon: Icons.medication_rounded,
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 18, 20, 6),
            child: TextField(
              onChanged: (v) {
                setState(() {
                  _kata = v.trim();
                });
              },
              decoration: hiasPencarian('Cari nama obat...'),
            ),
          ),
          SizedBox(
            height: 54,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.fromLTRB(20, 8, 12, 8),
              children: [
                for (final k in daftarKategori)
                  ChipPilihan(
                    teks: k,
                    aktif: _kategori == k,
                    onTap: () {
                      setState(() {
                        _kategori = k;
                      });
                    },
                  ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(22, 0, 20, 0),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Menampilkan ${hasil.length} dari ${daftarObat.length} obat',
                style: const TextStyle(color: Warna.redup, fontSize: 12),
              ),
            ),
          ),
          Expanded(
            child: hasil.isEmpty
                ? const DataKosong(
                    teks:
                        'Obat tidak ditemukan.\nCoba kata kunci atau kategori lain.',
                    ikon: Icons.search_off_rounded,
                  )
                : GridView.builder(
                    padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
                    itemCount: hasil.length,
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          crossAxisSpacing: 16,
                          mainAxisSpacing: 18,
                          childAspectRatio: 0.66,
                        ),
                    itemBuilder: (context, i) {
                      final b = hasil[i];
                      return GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            rute(ObatDetailPage(obat: b)),
                          );
                        },
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: Hero(
                                tag: 'cover-${b.id}',
                                child: Material(
                                  type: MaterialType.transparency,
                                  child: CoverObat(obat: b),
                                ),
                              ),
                            ),
                            const SizedBox(height: 10),
                            Text(
                              b.nama,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontWeight: FontWeight.w900,
                                fontSize: 13.5,
                                height: 1.25,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              b.golongan,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                color: Warna.redup,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
