import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../core/format.dart';
import '../../core/tema.dart';
import '../../core/transisi.dart';
import '../../data/data_dummy.dart';
import '../../widgets/kerangka_halaman.dart';
import '../../widgets/komponen.dart';

class HasilCekPage extends StatelessWidget {
  const HasilCekPage({super.key});

  @override
  Widget build(BuildContext context) {
    final skor = hitungSkor();
    final status = statusSkor(skor);

    return KerangkaHalaman(
      judul: 'Hasil Cek',
      subjudul: 'Pemeriksaan kesehatan terakhir',
      ikon: Icons.monitor_heart_rounded,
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
              child: Row(
                children: [
                  TweenAnimationBuilder<double>(
                    tween: Tween<double>(begin: 0, end: skor / 100),
                    duration: const Duration(milliseconds: 1100),
                    curve: Curves.easeOutCubic,
                    builder: (context, v, _) {
                      return SizedBox(
                        width: 112,
                        height: 112,
                        child: CustomPaint(
                          painter: _CincinPainter(v),
                          child: Center(
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  skor.round().toString(),
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 30,
                                    fontWeight: FontWeight.w900,
                                  ),
                                ),
                                const Text(
                                  'SKOR',
                                  style: TextStyle(
                                    color: Colors.white70,
                                    fontSize: 12,
                                    letterSpacing: 1.5,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                  const SizedBox(width: 20),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Kondisi $status',
                          style: const TextStyle(
                            color: Warna.aksen,
                            fontSize: 17,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          '${daftarHasilCek.length} parameter diperiksa',
                          style: const TextStyle(color: Colors.white),
                        ),
                        const Text(
                          'Pemeriksaan: 28 Okt 2026',
                          style: TextStyle(color: Colors.white70),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 22),
          const JudulBagian(judul: 'Hasil per Parameter'),
          for (int i = 0; i < daftarHasilCek.length; i++)
            Muncul(
              urutan: i,
              child: _KartuHasil(indeks: i),
            ),
        ],
      ),
    );
  }
}

class _KartuHasil extends StatelessWidget {
  final int indeks;

  const _KartuHasil({required this.indeks});

  @override
  Widget build(BuildContext context) {
    final h = daftarHasilCek[indeks];
    final status = statusSkor(h.skor);
    final warna = warnaStatus(status);

    return KartuPutih(
      padding: const EdgeInsets.all(14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      h.parameter,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontWeight: FontWeight.w900,
                        fontSize: 14.5,
                      ),
                    ),
                    Text(
                      h.hasil,
                      style: const TextStyle(
                        color: Warna.primer,
                        fontWeight: FontWeight.w800,
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
              ),
              LabelChip(teks: status, warna: warna),
            ],
          ),
          const SizedBox(height: 12),
          TweenAnimationBuilder<double>(
            tween: Tween<double>(begin: 0, end: h.skor / 100),
            duration: const Duration(milliseconds: 900),
            curve: Curves.easeOutCubic,
            builder: (context, v, _) {
              return ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: LinearProgressIndicator(
                  value: v,
                  minHeight: 9,
                  color: warna,
                  backgroundColor: warna.withValues(alpha: 0.12),
                ),
              );
            },
          ),
          const SizedBox(height: 8),
          Text(
            h.keterangan,
            style: const TextStyle(color: Warna.redup, fontSize: 12),
          ),
        ],
      ),
    );
  }
}

class _CincinPainter extends CustomPainter {
  final double nilai;

  _CincinPainter(this.nilai);

  @override
  void paint(Canvas canvas, Size size) {
    final pusat = size.center(Offset.zero);
    final radius = size.width / 2 - 8;
    final dasar = Paint()
      ..color = Colors.white24
      ..style = PaintingStyle.stroke
      ..strokeWidth = 11
      ..strokeCap = StrokeCap.round;
    final isi = Paint()
      ..color = Warna.aksen
      ..style = PaintingStyle.stroke
      ..strokeWidth = 11
      ..strokeCap = StrokeCap.round;
    canvas.drawCircle(pusat, radius, dasar);
    canvas.drawArc(
      Rect.fromCircle(center: pusat, radius: radius),
      -math.pi / 2,
      2 * math.pi * nilai,
      false,
      isi,
    );
  }

  @override
  bool shouldRepaint(covariant _CincinPainter lama) => lama.nilai != nilai;
}
