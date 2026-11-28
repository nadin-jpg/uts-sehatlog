import 'package:flutter/material.dart';

import '../core/menu_layanan.dart';
import '../core/tema.dart';
import '../core/transisi.dart';
import '../widgets/komponen.dart';
import '../widgets/kerangka_halaman.dart';

class SemuaMenuPage extends StatelessWidget {
  const SemuaMenuPage({super.key});

  @override
  Widget build(BuildContext context) {
    return KerangkaHalaman(
      judul: 'Semua Menu',
      subjudul: '${daftarMenu.length} menu layanan',
      ikon: Icons.apps_rounded,
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 20, 20, 24),
        children: [
          for (int i = 0; i < daftarMenu.length; i++)
            Muncul(
              urutan: i,
              child: KartuPutih(
                onTap: () {
                  Navigator.push(context, rute(daftarMenu[i].buka()));
                },
                child: Row(
                  children: [
                    IkonBulat(
                      ikon: daftarMenu[i].ikon,
                      warna: daftarMenu[i].warna,
                      ukuran: 48,
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            daftarMenu[i].judul,
                            style: const TextStyle(
                              fontWeight: FontWeight.w900,
                              fontSize: 15.5,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            daftarMenu[i].info(),
                            style: const TextStyle(
                              color: Warna.redup,
                              fontSize: 12.5,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const Icon(Icons.chevron_right_rounded, color: Warna.redup),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}
