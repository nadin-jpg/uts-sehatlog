import 'package:flutter/material.dart';

import '../core/data_diri.dart';
import '../core/tema.dart';
import '../core/transisi.dart';
import '../widgets/foto_profil.dart';
import '../widgets/komponen.dart';
import 'login_page.dart';
import 'tentang_page.dart';

class ProfilTab extends StatelessWidget {
  const ProfilTab({super.key});

  void _konfirmasiKeluar(BuildContext context) {
    showDialog<void>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(26),
          ),
          backgroundColor: Colors.white,
          icon: const IkonBulat(
            ikon: Icons.logout_rounded,
            warna: Warna.bahaya,
            ukuran: 54,
          ),
          title: const Text(
            'Keluar dari akun?',
            style: TextStyle(fontWeight: FontWeight.w900),
          ),
          content: const Text(
            'Kamu perlu masuk lagi untuk memakai ${Diri.namaApp}.',
            textAlign: TextAlign.center,
          ),
          actionsAlignment: MainAxisAlignment.center,
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(),
              child: const Text(
                'Batal',
                style: TextStyle(
                  color: Warna.redup,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.of(dialogContext).pop();
                Navigator.pushAndRemoveUntil(
                  context,
                  rute(const LoginPage()),
                  (route) => false,
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Warna.bahaya,
                foregroundColor: Colors.white,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
              child: const Text(
                'Keluar',
                style: TextStyle(fontWeight: FontWeight.w800),
              ),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final atas = MediaQuery.of(context).padding.top;
    return SingleChildScrollView(
      child: Column(
        children: [
          Container(
            width: double.infinity,
            padding: EdgeInsets.fromLTRB(20, atas + 28, 20, 30),
            decoration: const BoxDecoration(
              gradient: Tema.gradienHijau,
              borderRadius: BorderRadius.vertical(bottom: Radius.circular(40)),
            ),
            child: Column(
              children: [
                const FotoProfil(ukuran: 118),
                const SizedBox(height: 14),
                const Text(
                  Diri.nama,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 23,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const SizedBox(height: 4),
                const Text(
                  'NIM ${Diri.nim}',
                  style: TextStyle(color: Colors.white70, fontSize: 13.5),
                ),
                const SizedBox(height: 12),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: Warna.aksen,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Text(
                    '${Diri.prodi} • ${Diri.kelas}',
                    style: TextStyle(
                      color: Warna.sekunder,
                      fontWeight: FontWeight.w900,
                      fontSize: 12.5,
                    ),
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 24, 20, 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const JudulBagian(judul: 'Data Diri'),
                const Muncul(
                  child: KartuPutih(
                    padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    child: Column(
                      children: [
                        BarisData(
                          ikon: Icons.school_rounded,
                          label: 'Program studi',
                          nilai: Diri.prodi,
                        ),
                        Divider(height: 1, color: Warna.garis),
                        BarisData(
                          ikon: Icons.groups_rounded,
                          label: 'Kelas',
                          nilai: Diri.kelas,
                        ),
                        Divider(height: 1, color: Warna.garis),
                        BarisData(
                          ikon: Icons.email_rounded,
                          label: 'Email',
                          nilai: Diri.email,
                        ),
                        Divider(height: 1, color: Warna.garis),
                        BarisData(
                          ikon: Icons.phone_rounded,
                          label: 'No. HP',
                          nilai: Diri.noHp,
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 14),
                SizedBox(
                  width: double.infinity,
                  height: 52,
                  child: ElevatedButton.icon(
                    onPressed: () {
                      Navigator.push(context, rute(const TentangPage()));
                    },
                    icon: const Icon(Icons.info_rounded),
                    label: const Text(
                      'Biodata Aplikasi',
                      style: TextStyle(
                        fontWeight: FontWeight.w800,
                        fontSize: 15,
                      ),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Warna.primer,
                      foregroundColor: Colors.white,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                SizedBox(
                  width: double.infinity,
                  height: 52,
                  child: OutlinedButton.icon(
                    onPressed: () => _konfirmasiKeluar(context),
                    icon: const Icon(Icons.logout_rounded),
                    label: const Text(
                      'Logout',
                      style: TextStyle(
                        fontWeight: FontWeight.w800,
                        fontSize: 15,
                      ),
                    ),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: Warna.bahaya,
                      side: const BorderSide(color: Warna.bahaya),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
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
