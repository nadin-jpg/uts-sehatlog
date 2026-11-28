import 'package:flutter/material.dart';

class Dokter {
  final String kode;
  final String nama;
  final String spesialis;
  final int pengalaman;
  final String ruang;
  final String deskripsi;

  const Dokter({
    required this.kode,
    required this.nama,
    required this.spesialis,
    required this.pengalaman,
    required this.ruang,
    required this.deskripsi,
  });
}

class HasilCek {
  final String parameter;
  final String hasil;
  final double skor;
  final String keterangan;

  const HasilCek(this.parameter, this.hasil, this.skor, this.keterangan);
}

class Obat {
  final String id;
  final String nama;
  final String golongan;
  final String produsen;
  final String kemasan;
  final String kategori;
  final String kegunaan;
  final String aturan;
  final String peringatan;
  final Color warna;
  final IconData ikon;

  const Obat({
    required this.id,
    required this.nama,
    required this.golongan,
    required this.produsen,
    required this.kemasan,
    required this.kategori,
    required this.kegunaan,
    required this.aturan,
    required this.peringatan,
    required this.warna,
    required this.ikon,
  });
}

class Artikel {
  final String judul;
  final String penulis;
  final String tanggal;
  final String kategori;
  final String sumber;
  final String isi;

  const Artikel({
    required this.judul,
    required this.penulis,
    required this.tanggal,
    required this.kategori,
    required this.sumber,
    required this.isi,
  });
}

class Jadwal {
  final String hari;
  final String mulai;
  final String selesai;
  final String kode;
  final String ruang;

  const Jadwal(this.hari, this.mulai, this.selesai, this.kode, this.ruang);
}

class Pengingat {
  final String obat;
  final String dosis;
  final String aturan;
  final String jam;
  bool selesai;

  Pengingat({
    required this.obat,
    required this.dosis,
    required this.aturan,
    required this.jam,
    this.selesai = false,
  });
}

class Kebiasaan {
  final String nama;
  final IconData ikon;
  final int tercapai;
  final int sebagian;
  final int terlewat;
  final int istirahat;

  const Kebiasaan(
    this.nama,
    this.ikon,
    this.tercapai,
    this.sebagian,
    this.terlewat,
    this.istirahat,
  );

  int get total => tercapai + sebagian + terlewat + istirahat;
  double get persen => total == 0 ? 0 : tercapai * 100 / total;
}

class InfoLayanan {
  final String judul;
  final String tanggal;
  final String kategori;
  final String isi;

  const InfoLayanan({
    required this.judul,
    required this.tanggal,
    required this.kategori,
    required this.isi,
  });
}

class Aktivitas {
  final String judul;
  final String keterangan;
  final String waktu;
  final String kelompok;
  final IconData ikon;
  final Color warna;

  const Aktivitas({
    required this.judul,
    required this.keterangan,
    required this.waktu,
    required this.kelompok,
    required this.ikon,
    required this.warna,
  });
}

class PesanChat {
  final String teks;
  final bool saya;
  final String jam;

  const PesanChat(this.teks, this.saya, this.jam);
}

class Percakapan {
  final String nama;
  final String peran;
  final Color warna;
  final String waktu;
  int belumDibaca;
  final List<PesanChat> pesan;

  Percakapan({
    required this.nama,
    required this.peran,
    required this.warna,
    required this.waktu,
    required this.belumDibaca,
    required this.pesan,
  });

  String get pesanTerakhir => pesan.isEmpty ? '' : pesan.last.teks;
}

class Notifikasi {
  final String judul;
  final String isi;
  final String waktu;
  final IconData ikon;
  final Color warna;
  bool dibaca;

  Notifikasi({
    required this.judul,
    required this.isi,
    required this.waktu,
    required this.ikon,
    required this.warna,
    this.dibaca = false,
  });
}
