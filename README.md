# SehatLog

> Sehat itu mudah, mulai hari ini.

SehatLog adalah aplikasi asisten kesehatan berbasis **Flutter**, dibuat untuk Ujian Tengah Semester (UTS) mata kuliah Pemrograman Mobile. Aplikasi ini membantu pengguna memantau kesehatan sehari-hari: melihat dokter dan jadwal praktik, hasil pemeriksaan, info obat, pengingat minum obat, dan kebiasaan sehat. Seluruh data bersifat dummy (lokal), tanpa server.

## Identitas

| | |
|---|---|
| Nama | Nadia Mirela |
| NIM | 24021098 |
| Kelas | TI.3 (D-III Teknologi Informasi) |
| Mata kuliah | Pemrograman Mobile |
| Dosen pengampu | Hermanto, S.Kom, M.Kom |
| Tahun akademik | 2026/2027 |

## Fitur

**Alur aplikasi:** Splash Screen (animasi) → Login (validasi form, tombol tampil/sembunyi password) → Beranda dengan 4 tab navigasi bawah.

**Beranda:** kartu "Kesehatan Saya", grid 8 menu layanan, widget "Praktik Hari Ini", dan "Obat Berikutnya".

**8 menu layanan**

| Menu | Isi |
|---|---|
| Dokter | Daftar 8 dokter beserta halaman detail dan tombol janji temu |
| Hasil Cek | Skor kesehatan (grafik lingkaran) dan hasil per parameter |
| Info Obat | Daftar obat dengan pencarian, filter kategori, dan halaman detail |
| Artikel | Artikel kesehatan dengan pencarian, filter kategori, dan halaman detail |
| Jadwal Praktik | Jadwal dokter Senin sampai Sabtu dalam bentuk TabBar |
| Pengingat Obat | Daftar jam minum obat dengan checkbox, progres, dan filter |
| Kebiasaan Sehat | Rekap 14 hari: minum air, olahraga, tidur, dan lainnya |
| Info Layanan | Informasi layanan kesehatan dengan halaman detail |

**4 tab navigasi:** Beranda, Aktivitas (timeline), Pesan (daftar percakapan dan halaman obrolan), Profil.

**Halaman pendukung:** Notifikasi (ikon lonceng), Lihat Semua Menu, Biodata Aplikasi, dan dialog Logout.

## Tema desain

| Peran | Warna |
|---|---|
| Primary | `#0B8F5A` |
| Secondary | `#0A4D3C` |
| Accent | `#F4A93A` |
| Background | `#F2F8F5` |

Font: **Nunito** (paket `google_fonts`). Logo berupa kapsul obat dua warna di dalam kotak hijau, digambar dengan widget Flutter (tanpa gambar eksternal).

## Tugas Lanjutan UTS #12

Tiga menu dihidupkan dengan teknik terbaru:

1. **Pengingat Obat (Tugas):** `CheckboxListTile` dengan `setState` untuk menandai sudah atau belum diminum.
2. **Info Obat (Buku):** kolom pencarian yang bekerja bersama filter kategori. Menu Artikel (Jurnal) juga mendapat kolom pencarian.
3. **Jadwal Praktik (Jadwal):** `TabBar` Senin sampai Sabtu dengan lencana jumlah sesi per hari.

## Struktur folder

```
lib/
├── main.dart
├── core/        tema, data diri, format, transisi, daftar menu
├── data/        model dan data dummy
├── screens/     halaman dan tab (menu/ berisi halaman 8 menu)
└── widgets/     komponen yang dipakai ulang
```

## Cara menjalankan

Repositori ini berisi kode sumber (`lib`, `assets`, `pubspec.yaml`).

**Lewat FlutLab:** impor project lalu tekan Run.

**Lewat komputer:** di dalam folder project jalankan

```
flutter create .
flutter pub get
flutter run
```

Untuk foto profil, simpan foto sebagai `assets/images/foto_profil.jpg`. Jika belum ada, aplikasi menampilkan ikon pengganti.
