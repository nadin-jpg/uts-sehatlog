import 'package:flutter/material.dart';

import '../../core/tema.dart';
import '../../core/transisi.dart';
import '../../data/model.dart';
import '../../widgets/cover_obat.dart';
import '../../widgets/kerangka_halaman.dart';
import '../../widgets/komponen.dart';

class ObatDetailPage extends StatefulWidget {
  final Obat obat;

  const ObatDetailPage({super.key, required this.obat});

  @override
  State<ObatDetailPage> createState() => _ObatDetailPageState();
}

class _ObatDetailPageState extends State<ObatDetailPage> {
  bool _disimpan = false;

  @override
  Widget build(BuildContext context) {
    final o = widget.obat;
    return KerangkaHalaman(
      judul: 'Detail Obat',
      subjudul: o.kategori,
      ikon: Icons.medication_rounded,
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 24, 20, 28),
        children: [
          Center(
            child: Hero(
              tag: 'cover-${o.id}',
              child: Material(
                type: MaterialType.transparency,
                child: SizedBox(
                  width: 168,
                  height: 200,
                  child: CoverObat(obat: o),
                ),
              ),
            ),
          ),
          const SizedBox(height: 22),
          Muncul(
            child: Column(
              children: [
                Text(
                  o.nama,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w900,
                    height: 1.25,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  o.golongan,
                  style: const TextStyle(color: Warna.redup, fontSize: 14),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          Muncul(
            urutan: 1,
            child: Row(
              children: [
                _Kotak(label: 'Kemasan', nilai: o.kemasan),
                const SizedBox(width: 10),
                _Kotak(label: 'Produsen', nilai: o.produsen),
              ],
            ),
          ),
          const SizedBox(height: 22),
          const JudulBagian(judul: 'Kegunaan'),
          Muncul(
            urutan: 2,
            child: KartuPutih(
              child: Text(
                o.kegunaan,
                style: const TextStyle(height: 1.55, fontSize: 13.5),
              ),
            ),
          ),
          const SizedBox(height: 6),
          const JudulBagian(judul: 'Aturan Pakai'),
          Muncul(
            urutan: 3,
            child: KartuPutih(
              child: Text(
                o.aturan,
                style: const TextStyle(height: 1.55, fontSize: 13.5),
              ),
            ),
          ),
          const SizedBox(height: 6),
          Muncul(
            urutan: 4,
            child: Container(
              padding: const EdgeInsets.all(14),
              margin: const EdgeInsets.only(bottom: 16),
              decoration: BoxDecoration(
                color: Warna.aksen.withValues(alpha: 0.14),
                borderRadius: BorderRadius.circular(18),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(Icons.warning_amber_rounded, color: Warna.aksen),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      o.peringatan,
                      style: const TextStyle(fontSize: 12.5, height: 1.45),
                    ),
                  ),
                ],
              ),
            ),
          ),
          SizedBox(
            height: 52,
            child: ElevatedButton.icon(
              onPressed: () {
                setState(() {
                  _disimpan = !_disimpan;
                });
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      _disimpan
                          ? 'Ditambahkan ke kotak obat'
                          : 'Dihapus dari kotak obat',
                    ),
                  ),
                );
              },
              icon: Icon(
                _disimpan
                    ? Icons.bookmark_added_rounded
                    : Icons.bookmark_add_rounded,
              ),
              label: Text(
                _disimpan ? 'Ada di kotak obat' : 'Tambah ke kotak obat',
                style: const TextStyle(fontWeight: FontWeight.w800),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: _disimpan ? Warna.sekunder : Warna.primer,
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

class _Kotak extends StatelessWidget {
  final String label;
  final String nilai;

  const _Kotak({required this.label, required this.nilai});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 8),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: Warna.garis),
        ),
        child: Column(
          children: [
            Text(
              nilai,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontWeight: FontWeight.w900,
                fontSize: 14,
                color: Warna.primer,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              label,
              style: const TextStyle(color: Warna.redup, fontSize: 11.5),
            ),
          ],
        ),
      ),
    );
  }
}
