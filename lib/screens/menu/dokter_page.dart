import 'package:flutter/material.dart';

import '../../core/tema.dart';
import '../../core/transisi.dart';
import '../../data/data_dummy.dart';
import '../../widgets/kerangka_halaman.dart';
import '../../widgets/komponen.dart';
import 'dokter_detail_page.dart';

class DokterPage extends StatelessWidget {
  const DokterPage({super.key});

  @override
  Widget build(BuildContext context) {
    return KerangkaHalaman(
      judul: 'Dokter',
      subjudul: '${daftarDokter.length} dokter siap melayani',
      ikon: Icons.medical_services_rounded,
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 20, 20, 24),
        children: [
          for (int i = 0; i < daftarDokter.length; i++)
            Muncul(
              urutan: i,
              child: KartuPutih(
                padding: const EdgeInsets.all(14),
                onTap: () {
                  Navigator.push(
                    context,
                    rute(DokterDetailPage(dokter: daftarDokter[i])),
                  );
                },
                child: Row(
                  children: [
                    Container(
                      width: 56,
                      height: 56,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: Warna.mintMuda,
                        borderRadius: BorderRadius.circular(18),
                      ),
                      child: Text(
                        daftarDokter[i].kode,
                        style: const TextStyle(
                          color: Warna.primer,
                          fontWeight: FontWeight.w900,
                          fontSize: 12.5,
                        ),
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            daftarDokter[i].nama,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontWeight: FontWeight.w900,
                              fontSize: 14.5,
                            ),
                          ),
                          const SizedBox(height: 3),
                          Text(
                            daftarDokter[i].spesialis,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              color: Warna.redup,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 8),
                    Column(
                      children: [
                        Text(
                          '${daftarDokter[i].pengalaman}',
                          style: const TextStyle(
                            color: Warna.aksen,
                            fontSize: 24,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                        const Text(
                          'tahun',
                          style: TextStyle(color: Warna.redup, fontSize: 11),
                        ),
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
