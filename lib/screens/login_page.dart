import 'package:flutter/material.dart';

import '../core/data_diri.dart';
import '../core/tema.dart';
import '../core/transisi.dart';
import '../widgets/logo_app.dart';
import 'root_page.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _kunciForm = GlobalKey<FormState>();
  final _nimController = TextEditingController();
  final _sandiController = TextEditingController();
  bool _sembunyi = true;
  bool _ingat = true;

  @override
  void dispose() {
    _nimController.dispose();
    _sandiController.dispose();
    super.dispose();
  }

  void _masuk() {
    if (!(_kunciForm.currentState?.validate() ?? false)) return;
    Navigator.pushReplacement(context, rute(const RootPage()));
  }

  InputDecoration _hias(String label, IconData ikon, {Widget? akhir}) {
    return InputDecoration(
      labelText: label,
      prefixIcon: Icon(ikon, color: Warna.primer),
      suffixIcon: akhir,
      filled: true,
      fillColor: Warna.latar,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide.none,
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: const BorderSide(color: Warna.primer, width: 1.6),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: const BorderSide(color: Warna.bahaya),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: const BorderSide(color: Warna.bahaya, width: 1.6),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final atas = MediaQuery.of(context).padding.top;
    return Scaffold(
      backgroundColor: Warna.latar,
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              width: double.infinity,
              padding: EdgeInsets.fromLTRB(24, atas + 36, 24, 60),
              decoration: const BoxDecoration(
                gradient: Tema.gradienHijau,
                borderRadius: BorderRadius.vertical(
                  bottom: Radius.circular(44),
                ),
              ),
              child: Column(
                children: [
                  Hero(
                    tag: 'logo-app',
                    child: Container(
                      padding: const EdgeInsets.all(10),
                      decoration: const BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                      ),
                      child: const LogoApp(ukuran: 64),
                    ),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'Masuk ke ${Diri.namaApp}',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  const SizedBox(height: 6),
                  const Text(
                    'Gunakan NIM atau email untuk masuk',
                    style: TextStyle(color: Colors.white70, fontSize: 13.5),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(22, 22, 22, 28),
              child: Muncul(
                child: Container(
                  padding: const EdgeInsets.all(22),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(28),
                    border: Border.all(color: Warna.garis),
                    boxShadow: Tema.bayangan(),
                  ),
                  child: Form(
                    key: _kunciForm,
                    child: Column(
                      children: [
                        TextFormField(
                          controller: _nimController,
                          keyboardType: TextInputType.emailAddress,
                          textInputAction: TextInputAction.next,
                          decoration: _hias('NIM / Email', Icons.badge_rounded),
                          validator: (v) {
                            if (v == null || v.trim().isEmpty) {
                              return 'NIM atau email tidak boleh kosong';
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 16),
                        TextFormField(
                          controller: _sandiController,
                          obscureText: _sembunyi,
                          onFieldSubmitted: (_) => _masuk(),
                          decoration: _hias(
                            'Password',
                            Icons.lock_rounded,
                            akhir: IconButton(
                              onPressed: () {
                                setState(() {
                                  _sembunyi = !_sembunyi;
                                });
                              },
                              icon: Icon(
                                _sembunyi
                                    ? Icons.visibility_rounded
                                    : Icons.visibility_off_rounded,
                                color: Warna.redup,
                              ),
                            ),
                          ),
                          validator: (v) {
                            if (v == null || v.isEmpty) {
                              return 'Password tidak boleh kosong';
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 6),
                        Row(
                          children: [
                            Checkbox(
                              value: _ingat,
                              activeColor: Warna.primer,
                              onChanged: (v) {
                                setState(() {
                                  _ingat = v ?? false;
                                });
                              },
                            ),
                            const Expanded(
                              child: Text(
                                'Ingat saya',
                                style: TextStyle(fontSize: 13),
                              ),
                            ),
                            TextButton(
                              onPressed: () {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text(
                                      'Hubungi petugas untuk reset password',
                                    ),
                                  ),
                                );
                              },
                              child: const Text(
                                'Lupa password?',
                                style: TextStyle(
                                  color: Warna.primer,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),
                        SizedBox(
                          width: double.infinity,
                          height: 52,
                          child: ElevatedButton(
                            onPressed: _masuk,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Warna.primer,
                              foregroundColor: Colors.white,
                              elevation: 0,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(16),
                              ),
                            ),
                            child: const Text(
                              'Masuk',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            const Text(
              '${Diri.namaApp} ${Diri.versi} • ${Diri.slogan}',
              style: TextStyle(color: Warna.redup, fontSize: 12),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}
