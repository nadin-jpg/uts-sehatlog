import 'package:flutter/material.dart';

import '../../core/tema.dart';
import '../../core/transisi.dart';
import '../../data/data_dummy.dart';
import '../../widgets/kerangka_halaman.dart';
import '../../widgets/komponen.dart';
import 'info_layanan_detail_page.dart';

class InfoLayananPage extends StatelessWidget {
  const InfoLayananPage({super.key});

  @override
  Widget build(BuildContext context) {
    return KerangkaHalaman(
      judul: 'Info Layanan',
      subjudul: 'Informasi terbaru dari layanan kesehatan',
      ikon: Icons.campaign_rounded,
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 20, 20, 24),
        children: [
          for (int i = 0; i < daftarInfo.length; i++)
            Muncul(
              urutan: i,
              child: KartuPutih(
                onTap: () {
                  Navigator.push(
                    context,
                    rute(InfoLayananDetailPage(item: daftarInfo[i])),
                  );
                },
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: 5,
                      height: 74,
                      decoration: BoxDecoration(
                        color: warnaKategori(daftarInfo[i].kategori),
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              LabelChip(
                                teks: daftarInfo[i].kategori,
                                warna: warnaKategori(daftarInfo[i].kategori),
                              ),
                              const Spacer(),
                              Text(
                                daftarInfo[i].tanggal,
                                style: const TextStyle(
                                  color: Warna.redup,
                                  fontSize: 12,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          Text(
                            daftarInfo[i].judul,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontWeight: FontWeight.w900,
                              fontSize: 15,
                              height: 1.3,
                            ),
                          ),
                        ],
                      ),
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
