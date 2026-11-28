import 'package:flutter/material.dart';

import '../core/tema.dart';
import '../core/transisi.dart';
import '../data/data_dummy.dart';
import '../widgets/komponen.dart';
import '../widgets/kerangka_halaman.dart';

class NotifikasiPage extends StatefulWidget {
  const NotifikasiPage({super.key});

  @override
  State<NotifikasiPage> createState() => _NotifikasiPageState();
}

class _NotifikasiPageState extends State<NotifikasiPage> {
  void _perbarui() {
    notifBelumDibaca.value = jumlahNotifBelumDibaca;
    setState(() {});
  }

  void _tandaiSemua() {
    for (final n in daftarNotifikasi) {
      n.dibaca = true;
    }
    _perbarui();
  }

  @override
  Widget build(BuildContext context) {
    return KerangkaHalaman(
      judul: 'Notifikasi',
      subjudul: '$jumlahNotifBelumDibaca belum dibaca',
      ikon: Icons.notifications_rounded,
      aksi: [
        IconButton(
          tooltip: 'Tandai semua dibaca',
          onPressed: _tandaiSemua,
          icon: const Icon(Icons.done_all_rounded, color: Colors.white),
        ),
      ],
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 20, 20, 24),
        children: [
          for (int i = 0; i < daftarNotifikasi.length; i++)
            Muncul(
              urutan: i,
              child: KartuPutih(
                onTap: () {
                  daftarNotifikasi[i].dibaca = true;
                  _perbarui();
                },
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    IkonBulat(
                      ikon: daftarNotifikasi[i].ikon,
                      warna: daftarNotifikasi[i].warna,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: Text(
                                  daftarNotifikasi[i].judul,
                                  style: TextStyle(
                                    fontWeight: daftarNotifikasi[i].dibaca
                                        ? FontWeight.w700
                                        : FontWeight.w900,
                                    fontSize: 14.5,
                                  ),
                                ),
                              ),
                              if (!daftarNotifikasi[i].dibaca)
                                Container(
                                  width: 9,
                                  height: 9,
                                  decoration: const BoxDecoration(
                                    color: Warna.aksen,
                                    shape: BoxShape.circle,
                                  ),
                                ),
                            ],
                          ),
                          const SizedBox(height: 3),
                          Text(
                            daftarNotifikasi[i].isi,
                            style: const TextStyle(
                              color: Warna.redup,
                              fontSize: 12.5,
                              height: 1.35,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            daftarNotifikasi[i].waktu,
                            style: const TextStyle(
                              color: Warna.redup,
                              fontSize: 11,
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
