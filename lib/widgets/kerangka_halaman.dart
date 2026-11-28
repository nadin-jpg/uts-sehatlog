import 'package:flutter/material.dart';

import '../core/tema.dart';

/// Kerangka semua halaman: kepala hijau melengkung + isi di bawahnya.
class KerangkaHalaman extends StatelessWidget {
  final String judul;
  final String? subjudul;
  final IconData ikon;
  final Widget child;
  final bool tampilKembali;
  final List<Widget> aksi;

  const KerangkaHalaman({
    super.key,
    required this.judul,
    required this.child,
    this.subjudul,
    this.ikon = Icons.medication_rounded,
    this.tampilKembali = true,
    this.aksi = const [],
  });

  @override
  Widget build(BuildContext context) {
    final atas = MediaQuery.of(context).padding.top;
    return Scaffold(
      backgroundColor: Warna.latar,
      body: Column(
        children: [
          Container(
            width: double.infinity,
            padding: EdgeInsets.fromLTRB(8, atas + 8, 18, 22),
            decoration: const BoxDecoration(
              gradient: Tema.gradienHijau,
              borderRadius: BorderRadius.vertical(bottom: Radius.circular(30)),
            ),
            child: Row(
              children: [
                if (tampilKembali)
                  IconButton(
                    onPressed: () => Navigator.maybePop(context),
                    icon: const Icon(
                      Icons.arrow_back_ios_new_rounded,
                      color: Colors.white,
                      size: 20,
                    ),
                  )
                else
                  const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        judul,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 21,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      if (subjudul != null)
                        Text(
                          subjudul!,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            color: Colors.white70,
                            fontSize: 12.5,
                          ),
                        ),
                    ],
                  ),
                ),
                ...aksi,
                const SizedBox(width: 6),
                Container(
                  width: 42,
                  height: 42,
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.16),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(ikon, color: Warna.aksen, size: 22),
                ),
              ],
            ),
          ),
          Expanded(child: child),
        ],
      ),
    );
  }
}
