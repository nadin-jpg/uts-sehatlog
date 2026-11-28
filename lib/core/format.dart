const List<String> namaBulan = [
  'Jan',
  'Feb',
  'Mar',
  'Apr',
  'Mei',
  'Jun',
  'Jul',
  'Agu',
  'Sep',
  'Okt',
  'Nov',
  'Des',
];

const List<String> namaHari = [
  'Senin',
  'Selasa',
  'Rabu',
  'Kamis',
  'Jumat',
  'Sabtu',
  'Minggu',
];

String tanggalPendek(DateTime t) {
  final hari = namaHari[t.weekday - 1].substring(0, 3);
  return '$hari, ${t.day} ${namaBulan[t.month - 1]} ${t.year}';
}

/// Sisa waktu menuju deadline, dalam teks singkat.
String sisaWaktu(DateTime deadline) {
  final sekarang = DateTime.now();
  final a = DateTime(deadline.year, deadline.month, deadline.day);
  final b = DateTime(sekarang.year, sekarang.month, sekarang.day);
  final hari = a.difference(b).inDays;
  if (hari < 0) return 'Terlambat ${-hari} hari';
  if (hari == 0) return 'Hari ini';
  if (hari == 1) return 'Besok';
  return '$hari hari lagi';
}

String sapaanWaktu() {
  final jam = DateTime.now().hour;
  if (jam < 11) return 'Selamat pagi';
  if (jam < 15) return 'Selamat siang';
  if (jam < 18) return 'Selamat sore';
  return 'Selamat malam';
}

/// Status kesehatan dari skor 0-100.
String statusSkor(double skor) {
  if (skor >= 85) return 'Optimal';
  if (skor >= 75) return 'Baik';
  if (skor >= 65) return 'Waspada';
  return 'Perlu perhatian';
}
