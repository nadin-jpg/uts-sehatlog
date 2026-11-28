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

  void _ubahStatus(Pengingat p) {
    setState(() {
      p.selesai = !p.selesai;
    });
    pengingatVersi.value++;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          p.selesai
              ? '${p.obat} ditandai sudah diminum'
              : '${p.obat} dikembalikan ke belum diminum',
        ),
      ),
    );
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
      subjudul: '$sudah dari $total obat sudah diminum',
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
                onUbah: () => _ubahStatus(tampil[i]),
              ),
            ),
        ],
      ),
    );
  }
}

class _KartuPengingat extends StatelessWidget {
  final Pengingat pengingat;
  final VoidCallback onUbah;

  const _KartuPengingat({required this.pengingat, required this.onUbah});

  @override
  Widget build(BuildContext context) {
    final sudah = pengingat.selesai;

    return KartuPutih(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              LabelChip(
                teks: sudah ? 'Sudah diminum' : 'Belum diminum',
                warna: sudah ? Warna.primer : Warna.aksen,
                ikon: sudah
                    ? Icons.check_circle_rounded
                    : Icons.hourglass_bottom_rounded,
              ),
              const Spacer(),
              const Icon(Icons.alarm_rounded, size: 16, color: Warna.redup),
              const SizedBox(width: 4),
              Text(
                pengingat.jam,
                style: const TextStyle(
                  color: Warna.redup,
                  fontWeight: FontWeight.w800,
                  fontSize: 13,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            pengingat.obat,
            style: TextStyle(
              fontWeight: FontWeight.w900,
              fontSize: 15.5,
              decoration: sudah ? TextDecoration.lineThrough : null,
              color: sudah ? Warna.redup : Warna.tinta,
            ),
          ),
          const SizedBox(height: 3),
          Text(
            '${pengingat.dosis} • ${pengingat.aturan}',
            style: const TextStyle(color: Warna.redup, fontSize: 12.5),
          ),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            child: sudah
                ? OutlinedButton.icon(
                    onPressed: onUbah,
                    icon: const Icon(Icons.undo_rounded, size: 18),
                    label: const Text('Batalkan'),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: Warna.redup,
                      side: const BorderSide(color: Warna.garis),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                  )
                : ElevatedButton.icon(
                    onPressed: onUbah,
                    icon: const Icon(Icons.check_rounded, size: 18),
                    label: const Text(
                      'Tandai sudah diminum',
                      style: TextStyle(fontWeight: FontWeight.w800),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Warna.primer,
                      foregroundColor: Colors.white,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                  ),
          ),
        ],
      ),
    );
  }
}
