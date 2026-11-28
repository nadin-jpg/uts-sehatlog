import 'package:flutter/material.dart';

import '../core/data_diri.dart';
import '../core/format.dart';
import '../core/menu_layanan.dart';
import '../core/tema.dart';
import '../core/transisi.dart';
import '../data/data_dummy.dart';
import '../data/model.dart';
import '../widgets/foto_profil.dart';
import '../widgets/komponen.dart';
import '../widgets/logo_app.dart';
import 'menu/pengingat_page.dart';
import 'notifikasi_page.dart';
import 'semua_menu_page.dart';

class BerandaTab extends StatelessWidget {
  const BerandaTab({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          const _KepalaBeranda(),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 26, 20, 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                JudulBagian(
                  judul: 'Menu Layanan',
                  aksi: 'Lihat semua',
                  onAksi: () {
                    Navigator.push(context, rute(const SemuaMenuPage()));
                  },
                ),
                GridView.count(
                  crossAxisCount: 2,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  padding: EdgeInsets.zero,
                  mainAxisSpacing: 12,
                  crossAxisSpacing: 12,
                  childAspectRatio: 1.3,
                  children: [
                    for (int i = 0; i < daftarMenu.length; i++)
                      Muncul(
                        urutan: i,
                        child: _KotakMenu(menu: daftarMenu[i]),
                      ),
                  ],
                ),
                const SizedBox(height: 26),
                const _JadwalHariIni(),
                const SizedBox(height: 26),
                const _ObatBerikutnya(),
                const SizedBox(height: 26),
                const _TipKesehatan(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ---------------- Kepala: logo, lonceng, sapaan, kartu kesehatan ----------------
class _KepalaBeranda extends StatelessWidget {
  const _KepalaBeranda();

  @override
  Widget build(BuildContext context) {
    final atas = MediaQuery.of(context).padding.top;
    return Container(
      width: double.infinity,
      padding: EdgeInsets.fromLTRB(20, atas + 14, 20, 24),
      decoration: const BoxDecoration(
        gradient: Tema.gradienHijau,
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(36)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const LogoApp(ukuran: 42, terang: true),
              const SizedBox(width: 10),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      Diri.namaApp,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    Text(
                      'Asisten Kesehatan',
                      style: TextStyle(color: Colors.white70, fontSize: 12),
                    ),
                  ],
                ),
              ),
              ValueListenableBuilder<int>(
                valueListenable: notifBelumDibaca,
                builder: (context, jumlah, _) {
                  return GestureDetector(
                    onTap: () {
                      Navigator.push(context, rute(const NotifikasiPage()));
                    },
                    child: Stack(
                      clipBehavior: Clip.none,
                      children: [
                        Container(
                          width: 44,
                          height: 44,
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.16),
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            Icons.notifications_rounded,
                            color: Colors.white,
                          ),
                        ),
                        if (jumlah > 0)
                          Positioned(
                            right: -2,
                            top: -2,
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 6,
                                vertical: 2,
                              ),
                              decoration: BoxDecoration(
                                color: Warna.aksen,
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Text(
                                '$jumlah',
                                style: const TextStyle(
                                  color: Warna.sekunder,
                                  fontSize: 11,
                                  fontWeight: FontWeight.w900,
                                ),
                              ),
                            ),
                          ),
                      ],
                    ),
                  );
                },
              ),
            ],
          ),
          const SizedBox(height: 22),
          Row(
            children: [
              const FotoProfil(ukuran: 58),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      sapaanWaktu(),
                      style: const TextStyle(
                        color: Colors.white70,
                        fontSize: 13,
                      ),
                    ),
                    const SizedBox(height: 2),
                    const Text(
                      '${Diri.panggilan} 👋',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 26,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.14),
              borderRadius: BorderRadius.circular(24),
              border: Border.all(color: Colors.white.withValues(alpha: 0.25)),
            ),
            child: Column(
              children: [
                Row(
                  children: [
                    const Text(
                      'KESEHATAN SAYA',
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 11,
                        letterSpacing: 1.6,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const Spacer(),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: Warna.aksen,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        tanggalPendek(DateTime.now()),
                        style: TextStyle(
                          color: Warna.sekunder,
                          fontSize: 11,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    _Stat(
                      nilai: hitungSkor().round().toString(),
                      label: 'Skor\nSehat',
                    ),
                    const _GarisStat(),
                    _Stat(
                      nilai: '${daftarDokter.length}',
                      label: 'Dokter\nPraktik',
                    ),
                    const _GarisStat(),
                    ValueListenableBuilder<int>(
                      valueListenable: pengingatVersi,
                      builder: (context, _, anak) {
                        final sudah = daftarPengingat
                            .where((p) => p.selesai)
                            .length;
                        return _Stat(
                          nilai: '$sudah/${daftarPengingat.length}',
                          label: 'Obat\nHari Ini',
                        );
                      },
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Stat extends StatelessWidget {
  final String nilai;
  final String label;

  const _Stat({required this.nilai, required this.label});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        children: [
          Text(
            nilai,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 30,
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: Colors.white70,
              fontSize: 12,
              height: 1.2,
            ),
          ),
        ],
      ),
    );
  }
}

class _GarisStat extends StatelessWidget {
  const _GarisStat();

  @override
  Widget build(BuildContext context) {
    return Container(width: 1, height: 46, color: Colors.white24);
  }
}

// ---------------- Kotak menu ----------------
class _KotakMenu extends StatelessWidget {
  final MenuLayanan menu;

  const _KotakMenu({required this.menu});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        boxShadow: Tema.bayangan(),
      ),
      child: Material(
        color: Colors.white,
        clipBehavior: Clip.antiAlias,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(24),
          side: const BorderSide(color: Warna.garis),
        ),
        child: InkWell(
          onTap: () {
            Navigator.push(context, rute(menu.buka()));
          },
          child: Stack(
            children: [
              Positioned(
                right: -10,
                bottom: -14,
                child: Icon(
                  menu.ikon,
                  size: 84,
                  color: menu.warna.withValues(alpha: 0.09),
                ),
              ),
              Positioned.fill(
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      IkonBulat(ikon: menu.ikon, warna: menu.warna, ukuran: 40),
                      const Spacer(),
                      Text(
                        menu.judul,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 14.5,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        menu.info(),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 12,
                          color: Warna.redup,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ---------------- Jadwal hari ini ----------------
class _JadwalHariIni extends StatelessWidget {
  const _JadwalHariIni();

  @override
  Widget build(BuildContext context) {
    final sekarang = DateTime.now();
    String judul = 'Praktik Hari Ini';
    List<Jadwal> daftar = [];
    for (int i = 0; i < 7; i++) {
      final hari = namaHari[(sekarang.weekday - 1 + i) % 7];
      final cari = daftarJadwal.where((j) => j.hari == hari).toList();
      if (cari.isNotEmpty) {
        daftar = cari;
        if (i == 0) {
          judul = 'Praktik Hari Ini';
        } else if (i == 1) {
          judul = 'Praktik Besok';
        } else {
          judul = 'Praktik $hari';
        }
        break;
      }
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        JudulBagian(judul: judul),
        for (final j in daftar)
          KartuPutih(
            padding: const EdgeInsets.all(14),
            margin: const EdgeInsets.only(bottom: 10),
            child: Row(
              children: [
                SizedBox(
                  width: 52,
                  child: Column(
                    children: [
                      Text(
                        j.mulai,
                        style: const TextStyle(
                          fontWeight: FontWeight.w900,
                          fontSize: 15,
                        ),
                      ),
                      Text(
                        j.selesai,
                        style: const TextStyle(
                          color: Warna.redup,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  width: 4,
                  height: 42,
                  margin: const EdgeInsets.symmetric(horizontal: 12),
                  decoration: BoxDecoration(
                    color: Warna.primer,
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        dokterByKode(j.kode).nama,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontWeight: FontWeight.w800,
                          fontSize: 14.5,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        '${j.ruang} • ${dokterByKode(j.kode).spesialis}',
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
              ],
            ),
          ),
      ],
    );
  }
}

// ---------------- Obat berikutnya ----------------
class _ObatBerikutnya extends StatelessWidget {
  const _ObatBerikutnya();

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<int>(
      valueListenable: pengingatVersi,
      builder: (context, _, anak) {
        final belum = daftarPengingat.where((p) => !p.selesai).toList();
        belum.sort((a, b) => a.jam.compareTo(b.jam));

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const JudulBagian(judul: 'Obat Berikutnya'),
            if (belum.isEmpty)
              const KartuPutih(
                child: Row(
                  children: [
                    IkonBulat(
                      ikon: Icons.check_circle_rounded,
                      warna: Warna.primer,
                    ),
                    SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        'Semua obat hari ini sudah diminum. Kerja bagus!',
                        style: TextStyle(fontWeight: FontWeight.w700),
                      ),
                    ),
                  ],
                ),
              )
            else
              KartuPutih(
                onTap: () {
                  Navigator.push(context, rute(const PengingatPage()));
                },
                child: Row(
                  children: [
                    const IkonBulat(
                      ikon: Icons.alarm_rounded,
                      warna: Warna.aksen,
                      ukuran: 50,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            belum.first.obat,
                            style: const TextStyle(
                              fontWeight: FontWeight.w900,
                              fontSize: 15,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            '${belum.first.dosis} • ${belum.first.aturan}',
                            style: const TextStyle(
                              color: Warna.redup,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 8),
                    LabelChip(teks: belum.first.jam, warna: Warna.bahaya),
                  ],
                ),
              ),
          ],
        );
      },
    );
  }
}

// ---------------- Tip kesehatan ----------------
class _TipKesehatan extends StatelessWidget {
  const _TipKesehatan();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Warna.mintMuda,
        borderRadius: BorderRadius.circular(24),
      ),
      child: const Row(
        children: [
          IkonBulat(
            ikon: Icons.medication_rounded,
            warna: Warna.primer,
            ukuran: 54,
          ),
          SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Tahukah kamu?',
                  style: TextStyle(fontWeight: FontWeight.w900, fontSize: 15),
                ),
                SizedBox(height: 4),
                Text(
                  'Minum air putih minimal delapan gelas sehari dan tidur '
                  'cukup membantu tubuh tetap bugar saat aktivitas '
                  'padat.',
                  style: TextStyle(
                    fontSize: 12.5,
                    height: 1.45,
                    color: Warna.redup,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
