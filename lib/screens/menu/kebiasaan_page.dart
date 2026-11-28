import 'package:flutter/material.dart';

import '../../core/tema.dart';
import '../../core/transisi.dart';
import '../../data/data_dummy.dart';
import '../../data/model.dart';
import '../../widgets/kerangka_halaman.dart';
import '../../widgets/komponen.dart';

const Color _warnaTercapai = Warna.primer;
const Color _warnaSebagian = Warna.info;
const Color _warnaTerlewat = Warna.bahaya;
const Color _warnaIstirahat = Warna.aksen;

class KebiasaanPage extends StatelessWidget {
  const KebiasaanPage({super.key});

  @override
  Widget build(BuildContext context) {
    int tercapai = 0;
    int sebagian = 0;
    int terlewat = 0;
    int istirahat = 0;
    for (final k in daftarKebiasaan) {
      tercapai += k.tercapai;
      sebagian += k.sebagian;
      terlewat += k.terlewat;
      istirahat += k.istirahat;
    }
    final total = tercapai + sebagian + terlewat + istirahat;
    final rata = total == 0 ? 0.0 : tercapai * 100 / total;

    return KerangkaHalaman(
      judul: 'Kebiasaan Sehat',
      subjudul: 'Rekap 14 hari terakhir',
      ikon: Icons.self_improvement_rounded,
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 20, 20, 24),
        children: [
          Muncul(
            child: Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: Tema.gradienHijau,
                borderRadius: BorderRadius.circular(28),
                boxShadow: Tema.bayangan(),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Target tercapai',
                    style: TextStyle(color: Colors.white70, fontSize: 13),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '${rata.toStringAsFixed(1)}%',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 38,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  const SizedBox(height: 14),
                  Row(
                    children: [
                      _Ringkas(
                        label: 'Tercapai',
                        nilai: tercapai,
                        warna: _warnaTercapai,
                      ),
                      _Ringkas(
                        label: 'Sebagian',
                        nilai: sebagian,
                        warna: _warnaSebagian,
                      ),
                      _Ringkas(
                        label: 'Terlewat',
                        nilai: terlewat,
                        warna: _warnaTerlewat,
                      ),
                      _Ringkas(
                        label: 'Istirahat',
                        nilai: istirahat,
                        warna: _warnaIstirahat,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 22),
          const JudulBagian(judul: 'Per Kebiasaan'),
          for (int i = 0; i < daftarKebiasaan.length; i++)
            Muncul(
              urutan: i,
              child: _KartuKebiasaan(kebiasaan: daftarKebiasaan[i]),
            ),
        ],
      ),
    );
  }
}

class _Ringkas extends StatelessWidget {
  final String label;
  final int nilai;
  final Color warna;

  const _Ringkas({
    required this.label,
    required this.nilai,
    required this.warna,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        children: [
          Container(
            width: 10,
            height: 10,
            decoration: BoxDecoration(color: warna, shape: BoxShape.circle),
          ),
          const SizedBox(height: 6),
          Text(
            '$nilai',
            style: const TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.w900,
            ),
          ),
          Text(
            label,
            style: const TextStyle(color: Colors.white70, fontSize: 11.5),
          ),
        ],
      ),
    );
  }
}

class _KartuKebiasaan extends StatelessWidget {
  final Kebiasaan kebiasaan;

  const _KartuKebiasaan({required this.kebiasaan});

  Widget _segmen(int jumlah, Color warna) {
    if (jumlah <= 0) return const SizedBox.shrink();
    return Expanded(
      flex: jumlah,
      child: Container(height: 10, color: warna),
    );
  }

  Widget _legenda(String label, int nilai, Color warna) {
    return Padding(
      padding: const EdgeInsets.only(right: 14),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 9,
            height: 9,
            decoration: BoxDecoration(color: warna, shape: BoxShape.circle),
          ),
          const SizedBox(width: 5),
          Text(
            '$label $nilai',
            style: const TextStyle(fontSize: 12, color: Warna.redup),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final k = kebiasaan;
    final aman = k.persen >= 60;

    return KartuPutih(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              IkonBulat(ikon: k.ikon, warna: Warna.primer, ukuran: 40),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  k.nama,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontWeight: FontWeight.w900,
                    fontSize: 14.5,
                  ),
                ),
              ),
              Text(
                '${k.persen.round()}%',
                style: TextStyle(
                  color: aman ? Warna.primer : Warna.bahaya,
                  fontWeight: FontWeight.w900,
                  fontSize: 18,
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Padding(
            padding: const EdgeInsets.only(left: 52),
            child: Text(
              '${k.tercapai} dari ${k.total} hari tercapai',
              style: const TextStyle(color: Warna.redup, fontSize: 12),
            ),
          ),
          const SizedBox(height: 12),
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Row(
              children: [
                _segmen(k.tercapai, _warnaTercapai),
                _segmen(k.sebagian, _warnaSebagian),
                _segmen(k.terlewat, _warnaTerlewat),
                _segmen(k.istirahat, _warnaIstirahat),
              ],
            ),
          ),
          const SizedBox(height: 12),
          Wrap(
            runSpacing: 6,
            children: [
              _legenda('Tercapai', k.tercapai, _warnaTercapai),
              _legenda('Sebagian', k.sebagian, _warnaSebagian),
              _legenda('Terlewat', k.terlewat, _warnaTerlewat),
              _legenda('Istirahat', k.istirahat, _warnaIstirahat),
            ],
          ),
          if (!aman) ...[
            const SizedBox(height: 10),
            const LabelChip(
              teks: 'Di bawah target 60%',
              warna: Warna.bahaya,
              ikon: Icons.warning_amber_rounded,
            ),
          ],
        ],
      ),
    );
  }
}
