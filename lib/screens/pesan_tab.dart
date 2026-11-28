import 'package:flutter/material.dart';

import '../core/tema.dart';
import '../core/transisi.dart';
import '../data/data_dummy.dart';
import '../widgets/komponen.dart';
import '../widgets/kerangka_halaman.dart';
import 'chat_page.dart';

class PesanTab extends StatefulWidget {
  const PesanTab({super.key});

  @override
  State<PesanTab> createState() => _PesanTabState();
}

String _inisial(String nama) {
  // Lewati gelar "dr." supaya inisial memakai nama orangnya.
  final bersih = nama.replaceFirst(
    RegExp(r'^dr\.?\s*', caseSensitive: false),
    '',
  );
  final dasar = bersih.isEmpty ? nama : bersih;
  return dasar.substring(0, 1).toUpperCase();
}

class _PesanTabState extends State<PesanTab> {
  @override
  Widget build(BuildContext context) {
    return KerangkaHalaman(
      judul: 'Pesan',
      subjudul: 'Percakapan terbaru',
      ikon: Icons.chat_bubble_rounded,
      tampilKembali: false,
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 20, 20, 24),
        children: [
          for (int i = 0; i < daftarPercakapan.length; i++)
            Muncul(
              urutan: i,
              child: KartuPutih(
                padding: const EdgeInsets.all(12),
                onTap: () async {
                  await Navigator.push(
                    context,
                    rute(ChatPage(percakapan: daftarPercakapan[i])),
                  );
                  if (!mounted) return;
                  setState(() {});
                },
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 27,
                      backgroundColor: daftarPercakapan[i].warna.withValues(
                        alpha: 0.16,
                      ),
                      child: Text(
                        _inisial(daftarPercakapan[i].nama),
                        style: TextStyle(
                          color: daftarPercakapan[i].warna,
                          fontWeight: FontWeight.w900,
                          fontSize: 19,
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            daftarPercakapan[i].nama,
                            style: const TextStyle(
                              fontWeight: FontWeight.w900,
                              fontSize: 15,
                            ),
                          ),
                          const SizedBox(height: 3),
                          Text(
                            daftarPercakapan[i].pesanTerakhir,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              color: Warna.redup,
                              fontSize: 12.5,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 8),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          daftarPercakapan[i].waktu,
                          style: const TextStyle(
                            color: Warna.redup,
                            fontSize: 11.5,
                          ),
                        ),
                        const SizedBox(height: 6),
                        if (daftarPercakapan[i].belumDibaca > 0)
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 3,
                            ),
                            decoration: BoxDecoration(
                              color: Warna.primer,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Text(
                              '${daftarPercakapan[i].belumDibaca}',
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 11,
                                fontWeight: FontWeight.w900,
                              ),
                            ),
                          )
                        else
                          const SizedBox(height: 20),
                      ],
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}
