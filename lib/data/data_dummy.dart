import 'package:flutter/material.dart';

import '../core/tema.dart';
import 'model.dart';

// ============================================================
//  DATA DUMMY (statis / lokal). Tema: kesehatan.
// ============================================================

// ---------------- Dokter ----------------
const List<Dokter> daftarDokter = [
  Dokter(
    kode: 'DR01',
    nama: 'dr. Rina Marlina, Sp.PD',
    spesialis: 'Penyakit Dalam',
    pengalaman: 12,
    ruang: 'Poli Dalam',
    deskripsi:
        'Menangani keluhan penyakit dalam seperti tekanan darah tinggi, '
        'diabetes, gangguan lambung, dan kolesterol.',
  ),
  Dokter(
    kode: 'DR02',
    nama: 'dr. Hendra Wijaya, Sp.A',
    spesialis: 'Anak',
    pengalaman: 9,
    ruang: 'Poli Anak',
    deskripsi:
        'Memantau tumbuh kembang anak, imunisasi, serta menangani demam, '
        'batuk, dan gangguan pencernaan pada anak.',
  ),
  Dokter(
    kode: 'DR03',
    nama: 'dr. Dewi Kartika, Sp.OG',
    spesialis: 'Kandungan',
    pengalaman: 11,
    ruang: 'Poli Kandungan',
    deskripsi:
        'Pemeriksaan kehamilan, konsultasi program hamil, dan kesehatan '
        'reproduksi perempuan.',
  ),
  Dokter(
    kode: 'DR04',
    nama: 'dr. Budi Santoso, Sp.JP',
    spesialis: 'Jantung',
    pengalaman: 15,
    ruang: 'Poli Jantung',
    deskripsi:
        'Pemeriksaan jantung dan pembuluh darah, termasuk pencegahan '
        'penyakit jantung dan pemantauan tekanan darah.',
  ),
  Dokter(
    kode: 'DR05',
    nama: 'drg. Lia Permata',
    spesialis: 'Gigi dan Mulut',
    pengalaman: 7,
    ruang: 'Poli Gigi',
    deskripsi:
        'Pemeriksaan dan perawatan gigi, pembersihan karang gigi, serta '
        'konsultasi kesehatan mulut.',
  ),
  Dokter(
    kode: 'DR06',
    nama: 'dr. Agus Salim, Sp.M',
    spesialis: 'Mata',
    pengalaman: 10,
    ruang: 'Poli Mata',
    deskripsi:
        'Pemeriksaan ketajaman penglihatan, mata kering, dan pencegahan '
        'gangguan mata akibat layar.',
  ),
  Dokter(
    kode: 'DR07',
    nama: 'dr. Yusuf Maulana, Sp.KJ',
    spesialis: 'Kesehatan Jiwa',
    pengalaman: 8,
    ruang: 'Poli Jiwa',
    deskripsi:
        'Konsultasi stres, kecemasan, dan gangguan tidur, serta dukungan '
        'kesehatan mental bagi mahasiswa.',
  ),
  Dokter(
    kode: 'DR08',
    nama: 'dr. Sari Wulandari, Sp.GK',
    spesialis: 'Gizi Klinik',
    pengalaman: 6,
    ruang: 'Poli Gizi',
    deskripsi:
        'Konsultasi gizi dan diet, penyusunan menu seimbang, serta '
        'pengelolaan berat badan yang sehat.',
  ),
];

Dokter dokterByKode(String kode) {
  return daftarDokter.firstWhere((d) => d.kode == kode);
}

// ---------------- Hasil Cek ----------------
const List<HasilCek> daftarHasilCek = [
  HasilCek(
    'Tekanan Darah',
    '118/76 mmHg',
    88,
    'Normal, pertahankan pola hidup.',
  ),
  HasilCek(
    'Gula Darah Puasa',
    '92 mg/dL',
    91,
    'Di bawah batas normal 100 mg/dL.',
  ),
  HasilCek(
    'Kolesterol Total',
    '186 mg/dL',
    85,
    'Masih dalam batas yang diharapkan.',
  ),
  HasilCek('Asam Urat', '5,1 mg/dL', 78, 'Batasi makanan tinggi purin.'),
  HasilCek('Denyut Nadi', '76 bpm', 74, 'Normal, perbanyak olahraga ringan.'),
  HasilCek('Indeks Massa Tubuh', '21,8', 86, 'Berat badan ideal.'),
  HasilCek('Hemoglobin', '13,2 g/dL', 80, 'Normal, cukupi asupan zat besi.'),
  HasilCek('Saturasi Oksigen', '98 %', 82, 'Normal.'),
];

double hitungSkor() {
  if (daftarHasilCek.isEmpty) return 0;
  double jumlah = 0;
  for (final h in daftarHasilCek) {
    jumlah += h.skor;
  }
  return jumlah / daftarHasilCek.length;
}

// ---------------- Info Obat ----------------
const List<Obat> daftarObat = [
  Obat(
    id: 'o1',
    nama: 'Paracetamol 500 mg',
    golongan: 'Obat bebas',
    produsen: 'Sehat Farma',
    kemasan: 'Strip 10 tablet',
    kategori: 'Pereda Nyeri',
    kegunaan:
        'Menurunkan demam dan meredakan nyeri ringan seperti sakit kepala '
        'dan sakit gigi.',
    aturan: 'Dewasa 1 tablet, 3 sampai 4 kali sehari sesudah makan.',
    peringatan:
        'Jangan melebihi 8 tablet sehari. Hati-hati pada penyakit hati.',
    warna: Color(0xFF0B8F5A),
    ikon: Icons.medication_rounded,
  ),
  Obat(
    id: 'o2',
    nama: 'Amoksisilin 500 mg',
    golongan: 'Obat keras',
    produsen: 'Medika Utama',
    kemasan: 'Strip 10 kapsul',
    kategori: 'Antibiotik',
    kegunaan: 'Mengobati infeksi bakteri sesuai petunjuk dokter.',
    aturan: 'Sesuai resep dokter dan harus dihabiskan.',
    peringatan:
        'Hanya dengan resep dokter. Hentikan jika muncul ruam atau sesak.',
    warna: Color(0xFF2E86C1),
    ikon: Icons.vaccines_rounded,
  ),
  Obat(
    id: 'o3',
    nama: 'Vitamin C 500 mg',
    golongan: 'Suplemen',
    produsen: 'Vita Nusantara',
    kemasan: 'Botol 30 tablet',
    kategori: 'Vitamin',
    kegunaan: 'Membantu menjaga daya tahan tubuh.',
    aturan: '1 tablet sehari setelah makan.',
    peringatan: 'Asupan berlebihan dapat mengganggu lambung.',
    warna: Color(0xFFF4A93A),
    ikon: Icons.wb_sunny_rounded,
  ),
  Obat(
    id: 'o4',
    nama: 'Oralit',
    golongan: 'Obat bebas',
    produsen: 'Sehat Farma',
    kemasan: 'Sachet 4,1 gram',
    kategori: 'Pencernaan',
    kegunaan: 'Mengganti cairan dan elektrolit saat diare.',
    aturan:
        'Larutkan 1 sachet dalam 200 ml air matang, minum sedikit demi sedikit.',
    peringatan: 'Segera ke dokter bila diare lebih dari dua hari.',
    warna: Color(0xFF1B9AAA),
    ikon: Icons.water_drop_rounded,
  ),
  Obat(
    id: 'o5',
    nama: 'Antasida',
    golongan: 'Obat bebas',
    produsen: 'Medika Utama',
    kemasan: 'Botol sirup 60 ml',
    kategori: 'Lambung',
    kegunaan: 'Meredakan nyeri ulu hati dan kembung akibat asam lambung.',
    aturan: '1 sendok takar, 3 kali sehari, sebelum makan.',
    peringatan: 'Kocok dahulu sebelum diminum.',
    warna: Color(0xFF7D5BA6),
    ikon: Icons.healing_rounded,
  ),
  Obat(
    id: 'o6',
    nama: 'Cetirizin 10 mg',
    golongan: 'Obat bebas terbatas',
    produsen: 'Alergi Farma',
    kemasan: 'Strip 10 tablet',
    kategori: 'Alergi',
    kegunaan: 'Meredakan bersin, gatal, dan mata berair akibat alergi.',
    aturan: '1 tablet sehari, sebaiknya malam hari.',
    peringatan: 'Dapat menyebabkan kantuk. Jangan mengemudi setelah minum.',
    warna: Color(0xFFB5473D),
    ikon: Icons.air_rounded,
  ),
  Obat(
    id: 'o7',
    nama: 'Povidone Iodine',
    golongan: 'Obat bebas terbatas',
    produsen: 'Sehat Farma',
    kemasan: 'Botol 30 ml',
    kategori: 'Luka',
    kegunaan: 'Antiseptik untuk membersihkan luka ringan.',
    aturan: 'Oleskan tipis pada luka yang sudah dibersihkan.',
    peringatan: 'Hanya untuk pemakaian luar. Hindari pada luka dalam.',
    warna: Color(0xFFD64545),
    ikon: Icons.health_and_safety_rounded,
  ),
  Obat(
    id: 'o8',
    nama: 'Tablet Tambah Darah',
    golongan: 'Suplemen',
    produsen: 'Vita Nusantara',
    kemasan: 'Strip 10 tablet',
    kategori: 'Suplemen',
    kegunaan: 'Mencegah dan mengatasi kekurangan zat besi atau anemia.',
    aturan: '1 tablet seminggu, atau sesuai anjuran tenaga kesehatan.',
    peringatan: 'Dapat membuat feses berwarna gelap. Minum dengan air putih.',
    warna: Color(0xFF0A4D3C),
    ikon: Icons.favorite_rounded,
  ),
];

// ---------------- Artikel ----------------
const List<String> kategoriArtikel = [
  'Semua',
  'Gizi',
  'Penyakit Menular',
  'Ibu dan Anak',
  'Kesehatan Jiwa',
  'Obat',
];

const List<Artikel> daftarArtikel = [
  Artikel(
    judul: 'Enam Langkah Mencuci Tangan yang Benar',
    penulis: 'Tim Promosi Kesehatan',
    tanggal: '27 Okt 2026',
    kategori: 'Penyakit Menular',
    sumber: 'Pusat Edukasi SehatLog',
    isi:
        'Mencuci tangan dengan sabun selama sekitar 20 detik membantu '
        'mencegah penularan diare dan infeksi saluran napas. Basahi tangan, '
        'sabuni, gosok telapak, punggung tangan, sela jari, ujung jari, dan '
        'ibu jari, lalu bilas dan keringkan.\n\n'
        'Lakukan sebelum makan, setelah dari toilet, dan setelah beraktivitas '
        'di luar ruangan.',
  ),
  Artikel(
    judul: 'Menyusun Piring Makan Gizi Seimbang',
    penulis: 'dr. Sari Wulandari, Sp.GK',
    tanggal: '25 Okt 2026',
    kategori: 'Gizi',
    sumber: 'Pusat Edukasi SehatLog',
    isi:
        'Separuh piring sebaiknya berisi sayur dan buah, seperempat sumber '
        'karbohidrat, dan seperempat lauk pauk. Batasi gula, garam, dan '
        'lemak berlebih, serta cukupi minum air putih setiap hari.',
  ),
  Artikel(
    judul: 'Aturan Minum Antibiotik yang Aman',
    penulis: 'Apt. Hendra Wijaya',
    tanggal: '22 Okt 2026',
    kategori: 'Obat',
    sumber: 'Pusat Edukasi SehatLog',
    isi:
        'Antibiotik hanya diminum atas resep dokter dan harus dihabiskan '
        'sesuai anjuran. Menghentikan obat sebelum waktunya dapat membuat '
        'kuman menjadi kebal.',
  ),
  Artikel(
    judul: 'Mengenali Tanda Stunting pada Balita',
    penulis: 'dr. Hendra Wijaya, Sp.A',
    tanggal: '20 Okt 2026',
    kategori: 'Ibu dan Anak',
    sumber: 'Pusat Edukasi SehatLog',
    isi:
        'Stunting ditandai tinggi badan anak yang jauh di bawah rata-rata '
        'usianya. Pantau pertumbuhan di posyandu setiap bulan dan berikan '
        'makanan bergizi sejak masa kehamilan.',
  ),
  Artikel(
    judul: 'Mengelola Stres Saat Ujian',
    penulis: 'dr. Yusuf Maulana, Sp.KJ',
    tanggal: '18 Okt 2026',
    kategori: 'Kesehatan Jiwa',
    sumber: 'Pusat Edukasi SehatLog',
    isi:
        'Tidur cukup, olahraga ringan, dan jadwal belajar yang teratur '
        'membantu menurunkan stres menjelang ujian. Bila cemas berlebihan, '
        'bicarakan dengan orang terdekat atau tenaga profesional.',
  ),
  Artikel(
    judul: 'Pentingnya Imunisasi Dasar Lengkap',
    penulis: 'dr. Hendra Wijaya, Sp.A',
    tanggal: '15 Okt 2026',
    kategori: 'Penyakit Menular',
    sumber: 'Pusat Edukasi SehatLog',
    isi:
        'Imunisasi dasar melindungi anak dari penyakit berbahaya seperti '
        'campak, polio, dan hepatitis. Lengkapi jadwalnya di posyandu atau '
        'puskesmas terdekat.',
  ),
];

// ---------------- Jadwal Praktik ----------------
const List<String> hariPraktik = [
  'Senin',
  'Selasa',
  'Rabu',
  'Kamis',
  'Jumat',
  'Sabtu',
];

const List<Jadwal> daftarJadwal = [
  Jadwal('Senin', '08.00', '11.00', 'DR01', 'Poli Dalam'),
  Jadwal('Senin', '13.00', '16.00', 'DR05', 'Poli Gigi'),
  Jadwal('Selasa', '08.00', '12.00', 'DR02', 'Poli Anak'),
  Jadwal('Selasa', '13.00', '16.00', 'DR04', 'Poli Jantung'),
  Jadwal('Rabu', '08.00', '11.00', 'DR03', 'Poli Kandungan'),
  Jadwal('Rabu', '11.00', '14.00', 'DR08', 'Poli Gizi'),
  Jadwal('Kamis', '08.00', '11.00', 'DR06', 'Poli Mata'),
  Jadwal('Kamis', '13.00', '16.00', 'DR01', 'Poli Dalam'),
  Jadwal('Jumat', '09.00', '12.00', 'DR07', 'Poli Jiwa'),
  Jadwal('Sabtu', '09.00', '12.00', 'DR02', 'Poli Anak'),
];

// ---------------- Pengingat Obat ----------------
final List<Pengingat> daftarPengingat = [
  Pengingat(
    obat: 'Paracetamol 500 mg',
    dosis: '1 tablet',
    aturan: 'Sesudah makan',
    jam: '07.00',
    selesai: true,
  ),
  Pengingat(
    obat: 'Vitamin C 500 mg',
    dosis: '1 tablet',
    aturan: 'Pagi hari',
    jam: '08.00',
    selesai: true,
  ),
  Pengingat(
    obat: 'Tablet Tambah Darah',
    dosis: '1 tablet',
    aturan: 'Minum dengan air putih',
    jam: '13.00',
  ),
  Pengingat(
    obat: 'Antasida',
    dosis: '1 sendok takar',
    aturan: 'Sebelum makan malam',
    jam: '18.00',
  ),
  Pengingat(
    obat: 'Amoksisilin 500 mg',
    dosis: '1 kapsul',
    aturan: 'Sesudah makan, dihabiskan',
    jam: '20.00',
  ),
  Pengingat(
    obat: 'Vitamin D',
    dosis: '1 tablet',
    aturan: 'Malam hari',
    jam: '21.00',
  ),
];

/// Naik setiap kali status pengingat berubah, supaya Beranda ikut diperbarui.
final ValueNotifier<int> pengingatVersi = ValueNotifier<int>(0);

// ---------------- Kebiasaan Sehat (14 hari terakhir) ----------------
const List<Kebiasaan> daftarKebiasaan = [
  Kebiasaan('Minum air 8 gelas', Icons.water_drop_rounded, 11, 2, 1, 0),
  Kebiasaan('Olahraga 30 menit', Icons.directions_run_rounded, 8, 3, 2, 1),
  Kebiasaan('Tidur 7 jam', Icons.bedtime_rounded, 10, 2, 1, 1),
  Kebiasaan('Makan sayur dan buah', Icons.eco_rounded, 9, 3, 1, 1),
  Kebiasaan('Jalan 8.000 langkah', Icons.directions_walk_rounded, 7, 4, 2, 1),
  Kebiasaan('Sarapan pagi', Icons.free_breakfast_rounded, 12, 1, 1, 0),
  Kebiasaan('Tidak begadang', Icons.nightlight_rounded, 6, 4, 3, 1),
  Kebiasaan('Relaksasi 10 menit', Icons.self_improvement_rounded, 10, 2, 2, 0),
];

// ---------------- Info Layanan ----------------
const List<String> kategoriInfo = ['Layanan', 'Kegiatan', 'Info'];

Color warnaKategori(String kategori) {
  switch (kategori) {
    case 'Layanan':
      return Warna.primer;
    case 'Kegiatan':
      return Warna.ungu;
    default:
      return Warna.info;
  }
}

const List<InfoLayanan> daftarInfo = [
  InfoLayanan(
    judul: 'Jadwal Poli Anak Ditambah Hari Sabtu',
    tanggal: '28 Okt 2026',
    kategori: 'Layanan',
    isi:
        'Mulai pekan ini Poli Anak membuka praktik tambahan setiap hari '
        'Sabtu pukul 09.00 sampai 12.00. Pendaftaran dapat dilakukan '
        'langsung di loket atau melalui aplikasi.\n\n'
        'Harap membawa buku kesehatan ibu dan anak saat berkunjung.',
  ),
  InfoLayanan(
    judul: 'Pemeriksaan Kesehatan Gratis',
    tanggal: '26 Okt 2026',
    kategori: 'Kegiatan',
    isi:
        'Klinik membuka pemeriksaan tekanan darah, berat badan, dan gula '
        'darah gratis untuk seluruh pengunjung. Silakan datang pada jam '
        'pelayanan dengan membawa kartu identitas.',
  ),
  InfoLayanan(
    judul: 'Vaksinasi Influenza Dibuka',
    tanggal: '25 Okt 2026',
    kategori: 'Layanan',
    isi:
        'Vaksinasi influenza tersedia setiap Rabu dan Kamis pukul 09.00 '
        'sampai 14.00 di Poli Dalam. Kuota terbatas, daftar lebih awal.',
  ),
  InfoLayanan(
    judul: 'Libur Layanan Klinik',
    tanggal: '23 Okt 2026',
    kategori: 'Info',
    isi:
        'Klinik tutup pada tanggal merah. Untuk keadaan darurat, silakan '
        'menuju IGD rumah sakit terdekat atau hubungi 119.',
  ),
  InfoLayanan(
    judul: 'Lomba Poster Hidup Sehat',
    tanggal: '20 Okt 2026',
    kategori: 'Kegiatan',
    isi:
        'Terbuka untuk umum. Buat poster bertema hidup bersih dan sehat '
        'ukuran A4. Pemenang mendapat hadiah dan sertifikat.',
  ),
];

// ---------------- Aktivitas ----------------
const List<Aktivitas> daftarAktivitas = [
  Aktivitas(
    judul: 'Minum obat',
    keterangan: 'Vitamin C 500 mg • 08.00',
    waktu: '08.02',
    kelompok: 'Hari ini',
    ikon: Icons.medication_rounded,
    warna: Warna.primer,
  ),
  Aktivitas(
    judul: 'Cek tekanan darah',
    keterangan: '118/76 mmHg • Normal',
    waktu: '07.30',
    kelompok: 'Hari ini',
    ikon: Icons.monitor_heart_rounded,
    warna: Warna.bahaya,
  ),
  Aktivitas(
    judul: 'Membaca artikel',
    keterangan: 'Enam Langkah Mencuci Tangan',
    waktu: '07.10',
    kelompok: 'Hari ini',
    ikon: Icons.article_rounded,
    warna: Warna.aksen,
  ),
  Aktivitas(
    judul: 'Olahraga 30 menit',
    keterangan: 'Jalan pagi • 3,2 km',
    waktu: '16.30',
    kelompok: 'Kemarin',
    ikon: Icons.directions_run_rounded,
    warna: Warna.info,
  ),
  Aktivitas(
    judul: 'Hasil cek diperbarui',
    keterangan: 'Gula darah puasa • 92 mg/dL',
    waktu: '13.10',
    kelompok: 'Kemarin',
    ikon: Icons.insights_rounded,
    warna: Warna.ungu,
  ),
  Aktivitas(
    judul: 'Pesan baru dari dokter',
    keterangan: 'dr. Rina • Penyakit Dalam',
    waktu: '10.20',
    kelompok: 'Kemarin',
    ikon: Icons.chat_bubble_rounded,
    warna: Warna.primer,
  ),
  Aktivitas(
    judul: 'Konsultasi gizi',
    keterangan: 'dr. Sari • Poli Gizi',
    waktu: 'Senin',
    kelompok: 'Minggu ini',
    ikon: Icons.restaurant_rounded,
    warna: Warna.sekunder,
  ),
  Aktivitas(
    judul: 'Vaksin influenza',
    keterangan: 'Poli Dalam',
    waktu: 'Minggu',
    kelompok: 'Minggu ini',
    ikon: Icons.vaccines_rounded,
    warna: Warna.bahaya,
  ),
];

// ---------------- Pesan ----------------
final List<Percakapan> daftarPercakapan = [
  Percakapan(
    nama: 'dr. Rina',
    peran: 'Dokter Penyakit Dalam',
    warna: Warna.primer,
    waktu: '09.15',
    belumDibaca: 2,
    pesan: [
      PesanChat(
        'Selamat pagi, Bu. Tekanan darah saya hari ini 118/76.',
        true,
        '08.40',
      ),
      PesanChat(
        'Bagus, pertahankan pola makan dan olahraganya ya.',
        false,
        '09.10',
      ),
      PesanChat('Jangan lupa minum obat tepat waktu.', false, '09.15'),
    ],
  ),
  Percakapan(
    nama: 'Apotek Sehat',
    peran: 'Layanan apotek',
    warna: Warna.aksen,
    waktu: 'Kemarin',
    belumDibaca: 1,
    pesan: [
      PesanChat('Apakah stok tablet tambah darah tersedia?', true, '10.05'),
      PesanChat(
        'Tersedia, silakan diambil di loket mulai besok.',
        false,
        '10.20',
      ),
    ],
  ),
  Percakapan(
    nama: 'dr. Sari',
    peran: 'Ahli gizi klinik',
    warna: Warna.sekunder,
    waktu: 'Senin',
    belumDibaca: 0,
    pesan: [
      PesanChat(
        'Menu mingguan sudah saya kirim ke email Anda.',
        false,
        '14.00',
      ),
      PesanChat('Terima kasih, Bu. Akan saya coba.', true, '14.12'),
    ],
  ),
  Percakapan(
    nama: 'Keluarga',
    peran: 'Grup keluarga',
    warna: Warna.ungu,
    waktu: 'Minggu',
    belumDibaca: 0,
    pesan: [
      PesanChat('Minggu depan kita jalan pagi bareng ya.', false, '19.30'),
      PesanChat('Siap, aku ikut.', true, '19.41'),
    ],
  ),
];

// ---------------- Notifikasi ----------------
final List<Notifikasi> daftarNotifikasi = [
  Notifikasi(
    judul: 'Waktunya minum obat',
    isi: 'Tablet Tambah Darah, 1 tablet pukul 13.00.',
    waktu: '10 menit lalu',
    ikon: Icons.alarm_rounded,
    warna: Warna.bahaya,
  ),
  Notifikasi(
    judul: 'Info layanan baru',
    isi: 'Jadwal Poli Anak ditambah hari Sabtu.',
    waktu: '1 jam lalu',
    ikon: Icons.campaign_rounded,
    warna: Warna.aksen,
  ),
  Notifikasi(
    judul: 'Hasil cek diperbarui',
    isi: 'Skor kesehatanmu naik menjadi Baik.',
    waktu: 'Kemarin',
    ikon: Icons.insights_rounded,
    warna: Warna.ungu,
  ),
  Notifikasi(
    judul: 'Pesan dari dokter',
    isi: 'dr. Rina membalas pesanmu.',
    waktu: 'Kemarin',
    ikon: Icons.chat_bubble_rounded,
    warna: Warna.primer,
  ),
  Notifikasi(
    judul: 'Target minum air tercapai',
    isi: 'Kamu sudah minum 8 gelas hari ini.',
    waktu: '2 hari lalu',
    ikon: Icons.water_drop_rounded,
    warna: Warna.info,
    dibaca: true,
  ),
  Notifikasi(
    judul: 'Artikel baru',
    isi: 'Mengelola Stres Saat Ujian sudah tayang.',
    waktu: '3 hari lalu',
    ikon: Icons.article_rounded,
    warna: Warna.sekunder,
    dibaca: true,
  ),
];

int get jumlahNotifBelumDibaca =>
    daftarNotifikasi.where((n) => !n.dibaca).length;

/// Dipakai untuk lencana di ikon lonceng.
final ValueNotifier<int> notifBelumDibaca = ValueNotifier<int>(
  jumlahNotifBelumDibaca,
);
