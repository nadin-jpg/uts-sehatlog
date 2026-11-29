import 'package:flutter/material.dart';

import '../../core/tema.dart';
import '../../core/transisi.dart';
import '../../data/data_dummy.dart';
import '../../data/model.dart';
import '../../widgets/kerangka_halaman.dart';
import '../../widgets/komponen.dart';

class PengingatPage extends StatefulWidget {
  const PengingatPage({super.key});

  @override
  State<PengingatPage> createState() => _PengingatPageState();
}

class _PengingatPageState extends State<PengingatPage> {
  int _filter = 0; // 0 semua, 1 belum, 2 sudah
  static const List<String> _namaFilter = ['Semua', 'Belum', 'Sudah'];

  /// Dipanggil saat checkbox diubah: setState memperbarui halaman ini,
  /// pengingatVersi memperbarui Beranda.
  void _ubahStatus(Pengingat p, bool nilai) {
    setState(() {
      p.selesai = nilai;
    });
    pengingatVersi.value++;
  }

  @override
  Widget build(BuildContext context) {
    final sudah = daftarPengingat.where((p) => p.selesai).length;
    final total = daftarPengingat.length;

    final tampil = daftarPengingat.where((p) {
      if (_filter == 1) return !p.selesai;
      if (_filter == 2) return p.selesai;
      return true;
    }).toList();
    tampil.sort((a, b) => a.jam.compareTo(b.jam));

    return KerangkaHalaman(
      judul: 'Pengingat Obat',
      subjudul: '$sudah dari $total obat sudah diminum • centang jika sudah',
      ikon: Icons.alarm_rounded,
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 20, 20, 24),
        children: [
          Muncul(
            child: KartuPutih(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Text(
                        'Progres hari ini',
                        style: TextStyle(
                          fontWeight: FontWeight.w900,
                          fontSize: 15,
                        ),
                      ),
                      const Spacer(),
                      Text(
                        total == 0 ? '0%' : '${(sudah * 100 / total).round()}%',
                        style: const TextStyle(
                          color: Warna.primer,
                          fontWeight: FontWeight.w900,
                          fontSize: 18,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  TweenAnimationBuilder<double>(
                    tween: Tween<double>(
                      begin: 0,
                      end: total == 0 ? 0 : sudah / total,
                    ),
                    duration: const Duration(milliseconds: 500),
                    curve: Curves.easeOutCubic,
                    builder: (context, v, _) {
                      return ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: LinearProgressIndicator(
                          value: v,
                          minHeight: 10,
                          color: Warna.primer,
                          backgroundColor: Warna.mintMuda,
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
          Row(
            children: [
              for (int i = 0; i < _namaFilter.length; i++)
                Padding(
                  padding: const EdgeInsets.only(right: 8, bottom: 14),
                  child: GestureDetector(
                    onTap: () {
                      setState(() {
                        _filter = i;
                      });
                    },
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 220),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 18,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: _filter == i ? Warna.primer : Colors.white,
                        borderRadius: BorderRadius.circular(22),
                        border: Border.all(
                          color: _filter == i ? Warna.primer : Warna.garis,
                        ),
                      ),
                      child: Text(
                        _namaFilter[i],
                        style: TextStyle(
                          color: _filter == i ? Colors.white : Warna.tinta,
                          fontWeight: FontWeight.w800,
                          fontSize: 13,
                        ),
                      ),
                    ),
                  ),
                ),
            ],
          ),
          if (tampil.isEmpty)
            const Padding(
              padding: EdgeInsets.only(top: 30),
              child: DataKosong(
                teks: 'Tidak ada obat di kategori ini.',
                ikon: Icons.task_alt_rounded,
              ),
            ),
          for (int i = 0; i < tampil.length; i++)
            Muncul(
              urutan: i,
              child: _KartuPengingat(
                pengingat: tampil[i],
                onUbah: (nilai) => _ubahStatus(tampil[i], nilai),
              ),
            ),
        ],
      ),
    );
  }
}

class _KartuPengingat extends StatelessWidget {
  final Pengingat pengingat;
  final ValueChanged<bool> onUbah;

  const _KartuPengingat({required this.pengingat, required this.onUbah});

  @override
  Widget build(BuildContext context) {
    final sudah = pengingat.selesai;

    return KartuPutih(
      padding: EdgeInsets.zero,
      child: CheckboxListTile(
        value: sudah,
        onChanged: (nilai) => onUbah(nilai ?? false),
        activeColor: Warna.primer,
        controlAffinity: ListTileControlAffinity.leading,
        contentPadding: const EdgeInsets.fromLTRB(8, 6, 14, 6),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(22)),
        title: Text(
          pengingat.obat,
          style: TextStyle(
            fontWeight: FontWeight.w900,
            fontSize: 15,
            decoration: sudah ? TextDecoration.lineThrough : null,
            color: sudah ? Warna.redup : Warna.tinta,
          ),
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 3),
          child: Text(
            '${pengingat.dosis} • ${pengingat.aturan}',
            style: const TextStyle(color: Warna.redup, fontSize: 12.5),
          ),
        ),
        secondary: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.alarm_rounded, size: 18, color: Warna.redup),
            const SizedBox(height: 2),
            Text(
              pengingat.jam,
              style: const TextStyle(
                color: Warna.redup,
                fontWeight: FontWeight.w800,
                fontSize: 12.5,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
