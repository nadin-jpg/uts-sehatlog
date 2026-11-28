import 'package:flutter/material.dart';

import '../core/tema.dart';
import '../data/model.dart';
import '../widgets/kerangka_halaman.dart';

class ChatPage extends StatefulWidget {
  final Percakapan percakapan;

  const ChatPage({super.key, required this.percakapan});

  @override
  State<ChatPage> createState() => _ChatPageState();
}

class _ChatPageState extends State<ChatPage> {
  final TextEditingController _teks = TextEditingController();
  final ScrollController _gulir = ScrollController();

  @override
  void initState() {
    super.initState();
    widget.percakapan.belumDibaca = 0;
    _keBawahNanti();
  }

  @override
  void dispose() {
    _teks.dispose();
    _gulir.dispose();
    super.dispose();
  }

  void _keBawahNanti() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!_gulir.hasClients) return;
      _gulir.animateTo(
        _gulir.position.maxScrollExtent,
        duration: const Duration(milliseconds: 260),
        curve: Curves.easeOut,
      );
    });
  }

  String _jam() {
    final n = DateTime.now();
    final j = n.hour.toString().padLeft(2, '0');
    final m = n.minute.toString().padLeft(2, '0');
    return '$j.$m';
  }

  void _kirim() {
    final isi = _teks.text.trim();
    if (isi.isEmpty) return;
    setState(() {
      widget.percakapan.pesan.add(PesanChat(isi, true, _jam()));
    });
    _teks.clear();
    _keBawahNanti();

    Future.delayed(const Duration(milliseconds: 1200), () {
      if (!mounted) return;
      setState(() {
        widget.percakapan.pesan.add(
          PesanChat('Terima kasih, pesanmu sudah diterima 👍', false, _jam()),
        );
      });
      _keBawahNanti();
    });
  }

  @override
  Widget build(BuildContext context) {
    final lebar = MediaQuery.of(context).size.width;
    final daftar = widget.percakapan.pesan;
    return KerangkaHalaman(
      judul: widget.percakapan.nama,
      subjudul: widget.percakapan.peran,
      ikon: Icons.chat_bubble_rounded,
      child: Column(
        children: [
          Expanded(
            child: ListView.builder(
              controller: _gulir,
              padding: const EdgeInsets.fromLTRB(16, 18, 16, 10),
              itemCount: daftar.length,
              itemBuilder: (context, i) {
                final p = daftar[i];
                return Align(
                  alignment: p.saya
                      ? Alignment.centerRight
                      : Alignment.centerLeft,
                  child: ConstrainedBox(
                    constraints: BoxConstraints(maxWidth: lebar * 0.74),
                    child: Container(
                      margin: const EdgeInsets.only(bottom: 10),
                      padding: const EdgeInsets.fromLTRB(14, 10, 14, 8),
                      decoration: BoxDecoration(
                        color: p.saya ? Warna.primer : Colors.white,
                        borderRadius: BorderRadius.only(
                          topLeft: const Radius.circular(20),
                          topRight: const Radius.circular(20),
                          bottomLeft: Radius.circular(p.saya ? 20 : 4),
                          bottomRight: Radius.circular(p.saya ? 4 : 20),
                        ),
                        border: p.saya ? null : Border.all(color: Warna.garis),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            p.teks,
                            style: TextStyle(
                              color: p.saya ? Colors.white : Warna.tinta,
                              fontSize: 14,
                              height: 1.35,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            p.jam,
                            style: TextStyle(
                              color: p.saya ? Colors.white70 : Warna.redup,
                              fontSize: 10.5,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          Container(
            color: Colors.white,
            child: SafeArea(
              top: false,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(14, 10, 14, 10),
                child: Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _teks,
                        onSubmitted: (_) => _kirim(),
                        textInputAction: TextInputAction.send,
                        decoration: InputDecoration(
                          hintText: 'Tulis pesan...',
                          filled: true,
                          fillColor: Warna.latar,
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 18,
                            vertical: 12,
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(26),
                            borderSide: BorderSide.none,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Material(
                      color: Warna.primer,
                      shape: const CircleBorder(),
                      child: InkWell(
                        customBorder: const CircleBorder(),
                        onTap: _kirim,
                        child: const Padding(
                          padding: EdgeInsets.all(13),
                          child: Icon(
                            Icons.send_rounded,
                            color: Colors.white,
                            size: 21,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
