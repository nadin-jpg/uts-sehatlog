import 'package:flutter/material.dart';

import '../core/tema.dart';
import 'aktivitas_tab.dart';
import 'beranda_tab.dart';
import 'pesan_tab.dart';
import 'profil_tab.dart';

/// Kerangka utama: 4 tab + bilah navigasi kapsul melayang di bawah.
class RootPage extends StatefulWidget {
  const RootPage({super.key});

  @override
  State<RootPage> createState() => _RootPageState();
}

class _RootPageState extends State<RootPage> {
  int _indeks = 0;

  Widget _halaman(int i) {
    switch (i) {
      case 1:
        return const AktivitasTab();
      case 2:
        return const PesanTab();
      case 3:
        return const ProfilTab();
      default:
        return const BerandaTab();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Warna.latar,
      body: AnimatedSwitcher(
        duration: const Duration(milliseconds: 280),
        child: KeyedSubtree(
          key: ValueKey<int>(_indeks),
          child: _halaman(_indeks),
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: _NavKapsul(
          indeks: _indeks,
          onPilih: (i) {
            setState(() {
              _indeks = i;
            });
          },
        ),
      ),
    );
  }
}

class _ItemNav {
  final IconData ikon;
  final String label;

  const _ItemNav(this.ikon, this.label);
}

class _NavKapsul extends StatelessWidget {
  final int indeks;
  final ValueChanged<int> onPilih;

  const _NavKapsul({required this.indeks, required this.onPilih});

  static const List<_ItemNav> _item = [
    _ItemNav(Icons.home_rounded, 'Beranda'),
    _ItemNav(Icons.timeline_rounded, 'Aktivitas'),
    _ItemNav(Icons.chat_bubble_rounded, 'Pesan'),
    _ItemNav(Icons.person_rounded, 'Profil'),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 4, 16, 10),
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Warna.sekunder,
        borderRadius: BorderRadius.circular(34),
        boxShadow: [
          BoxShadow(
            color: Warna.sekunder.withValues(alpha: 0.35),
            blurRadius: 18,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          for (int i = 0; i < _item.length; i++)
            GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: () => onPilih(i),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 260),
                curve: Curves.easeOutCubic,
                padding: EdgeInsets.symmetric(
                  horizontal: i == indeks ? 16 : 12,
                  vertical: 12,
                ),
                decoration: BoxDecoration(
                  color: i == indeks ? Warna.aksen : Colors.transparent,
                  borderRadius: BorderRadius.circular(26),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      _item[i].ikon,
                      size: 24,
                      color: i == indeks ? Warna.sekunder : Colors.white70,
                    ),
                    AnimatedSize(
                      duration: const Duration(milliseconds: 260),
                      curve: Curves.easeOutCubic,
                      child: i == indeks
                          ? Padding(
                              padding: const EdgeInsets.only(left: 8),
                              child: Text(
                                _item[i].label,
                                style: const TextStyle(
                                  color: Warna.sekunder,
                                  fontWeight: FontWeight.w900,
                                  fontSize: 13.5,
                                ),
                              ),
                            )
                          : const SizedBox.shrink(),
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
