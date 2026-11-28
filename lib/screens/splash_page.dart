import 'package:flutter/material.dart';

import '../core/data_diri.dart';
import '../core/tema.dart';
import '../core/transisi.dart';
import '../widgets/logo_app.dart';
import 'login_page.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage>
    with SingleTickerProviderStateMixin {
  late final AnimationController _kontrol;
  late final Animation<double> _skala;
  late final Animation<double> _muncul;

  @override
  void initState() {
    super.initState();
    _kontrol = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1400),
    );
    _skala = Tween<double>(
      begin: 0.5,
      end: 1,
    ).animate(CurvedAnimation(parent: _kontrol, curve: Curves.easeOutBack));
    _muncul = CurvedAnimation(parent: _kontrol, curve: Curves.easeIn);
    _kontrol.forward();

    Future.delayed(const Duration(milliseconds: 2800), () {
      if (!mounted) return;
      Navigator.pushReplacement(context, rute(const LoginPage()));
    });
  }

  @override
  void dispose() {
    _kontrol.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(gradient: Tema.gradienHijau),
        child: Stack(
          children: [
            Positioned(
              top: -60,
              right: -50,
              child: _Lingkaran(ukuran: 200, alpha: 0.07),
            ),
            Positioned(
              bottom: -80,
              left: -60,
              child: _Lingkaran(ukuran: 260, alpha: 0.06),
            ),
            Center(
              child: FadeTransition(
                opacity: _muncul,
                child: ScaleTransition(
                  scale: _skala,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Hero(
                        tag: 'logo-app',
                        child: Container(
                          padding: const EdgeInsets.all(14),
                          decoration: const BoxDecoration(
                            color: Colors.white,
                            shape: BoxShape.circle,
                          ),
                          child: const LogoApp(ukuran: 84),
                        ),
                      ),
                      const SizedBox(height: 22),
                      const Text(
                        Diri.namaApp,
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 34,
                          fontWeight: FontWeight.w900,
                          letterSpacing: 1,
                        ),
                      ),
                      const SizedBox(height: 6),
                      const Text(
                        Diri.slogan,
                        style: TextStyle(color: Colors.white70, fontSize: 14),
                      ),
                      const SizedBox(height: 36),
                      const SizedBox(
                        width: 26,
                        height: 26,
                        child: CircularProgressIndicator(
                          strokeWidth: 3,
                          color: Warna.aksen,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Lingkaran extends StatelessWidget {
  final double ukuran;
  final double alpha;

  const _Lingkaran({required this.ukuran, required this.alpha});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: ukuran,
      height: ukuran,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: Colors.white.withValues(alpha: alpha),
      ),
    );
  }
}
