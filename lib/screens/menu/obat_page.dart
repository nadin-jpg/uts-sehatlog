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

  @override
  Widget build(BuildContext context) {
    final hasil = daftarObat.where((b) {
      final q = _kata.toLowerCase();
      return b.nama.toLowerCase().contains(q) ||
          b.kategori.toLowerCase().contains(q);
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
              decoration: InputDecoration(
                hintText: 'Cari nama atau jenis obat...',
                prefixIcon: const Icon(
                  Icons.search_rounded,
                  color: Warna.primer,
                ),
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
              ),
            ),
          ),
          Expanded(
            child: hasil.isEmpty
                ? const DataKosong(
                    teks: 'Obat tidak ditemukan.\nCoba kata kunci lain.',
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
