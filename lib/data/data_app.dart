import 'package:flutter/material.dart';

// Semua data di file ini adalah DATA DUMMY (lokal/statis) sesuai ketentuan soal.

/// Biodata asli pemilik aplikasi. WAJIB diisi dengan data asli sebelum dikumpulkan.
class Profil {
  static const String namaLengkap = 'Aidil'; // TODO: isi nama lengkap asli
  static const String panggilan = 'Aidil';
  static const String nim = '24021095'; // TODO: isi NIM asli
  static const String prodi = 'D3 Teknologi Informasi';
  static const String kelas = '3 A';
  static const String kampus = "Politeknik 'Aisyiyah Pontianak";
  static const String email = 'aidil@gmail.com'; // TODO
  static const String hp = '0812-8372-1234'; // TODO (boleh disamarkan)
  static const String foto = 'assets/images/poto.jpeg'; // TODO: foto asli

  static const String namaApp = 'Borneo Campus';
  static const String versi = 'v1.0.0';
  static const String framework = 'Flutter';
  static const String matkul = 'Pemrograman Mobile';
  static const String dosen = 'Hermanto, S.Kom, M.Kom';
  static const String tahunAkademik = '2026/2027';
  static const String semester = 'Semester 5';
}

// ---------------------------------------------------------------- Mata kuliah

class MataKuliah {
  final String kode;
  final String nama;
  final String dosen;
  final int sks;
  final String huruf;
  final int angka;
  final String deskripsi;
  int hadir; // bisa bertambah lewat presensi QR
  final int izin;
  final int sakit;
  final int alpa;

  MataKuliah({
    required this.kode,
    required this.nama,
    required this.dosen,
    required this.sks,
    required this.huruf,
    required this.angka,
    required this.deskripsi,
    required this.hadir,
    required this.izin,
    required this.sakit,
    required this.alpa,
  });

  int get totalPertemuan => hadir + izin + sakit + alpa;
  double get persenHadir => hadir / totalPertemuan;
}

final List<MataKuliah> dataMataKuliah = [
  MataKuliah(
    kode: 'TI 501',
    nama: 'Pemrograman Mobile',
    dosen: 'Hermanto, S.Kom, M.Kom',
    sks: 3,
    huruf: 'A',
    angka: 92,
    deskripsi:
        'Membangun aplikasi mobile lintas platform dengan Flutter: widget, '
        'navigasi, manajemen state, dan perancangan antarmuka.',
    hadir: 13,
    izin: 1,
    sakit: 0,
    alpa: 0,
  ),
  MataKuliah(
    kode: 'TI 505',
    nama: 'Manajemen Rekayasa Perangkat Lunak',
    dosen: 'Rahmat Hidayat, M.Kom',
    sks: 3,
    huruf: 'A-',
    angka: 86,
    deskripsi: 'Siklus hidup pengembangan perangkat lunak, perencanaan proyek, '
        'estimasi biaya, manajemen risiko, dan penjaminan kualitas.',
    hadir: 12,
    izin: 1,
    sakit: 1,
    alpa: 0,
  ),
  MataKuliah(
    kode: 'TI 502',
    nama: 'Basis Data Lanjut',
    dosen: 'Siti Aminah, M.T.',
    sks: 3,
    huruf: 'B+',
    angka: 82,
    deskripsi: 'Normalisasi, optimasi query, stored procedure, trigger, dan '
        'transaksi pada basis data relasional.',
    hadir: 12,
    izin: 0,
    sakit: 2,
    alpa: 0,
  ),
  MataKuliah(
    kode: 'TI 503',
    nama: 'Jaringan Komputer',
    dosen: 'Bambang Saputra, M.Kom',
    sks: 3,
    huruf: 'B',
    angka: 76,
    deskripsi: 'Model OSI dan TCP/IP, pengalamatan IP, routing, switching, dan '
        'konfigurasi jaringan lokal.',
    hadir: 11,
    izin: 1,
    sakit: 1,
    alpa: 1,
  ),
  MataKuliah(
    kode: 'TI 504',
    nama: 'Sistem Operasi',
    dosen: 'Dewi Lestari, M.Kom',
    sks: 3,
    huruf: 'B+',
    angka: 81,
    deskripsi: 'Manajemen proses, memori, berkas, dan penjadwalan pada sistem '
        'operasi, dengan praktikum Linux.',
    hadir: 12,
    izin: 1,
    sakit: 0,
    alpa: 1,
  ),
  MataKuliah(
    kode: 'TI 506',
    nama: 'Kecerdasan Buatan',
    dosen: 'Fajar Nugroho, M.T.',
    sks: 3,
    huruf: 'A-',
    angka: 87,
    deskripsi: 'Pencarian, representasi pengetahuan, pembelajaran mesin dasar, '
        'dan penerapannya pada kasus sederhana.',
    hadir: 13,
    izin: 0,
    sakit: 1,
    alpa: 0,
  ),
  MataKuliah(
    kode: 'TI 507',
    nama: 'Keamanan Informasi',
    dosen: 'Lina Marlina, M.Kom',
    sks: 2,
    huruf: 'B+',
    angka: 80,
    deskripsi: 'Prinsip kerahasiaan, integritas, dan ketersediaan; kriptografi '
        'dasar; serta keamanan aplikasi dan jaringan.',
    hadir: 12,
    izin: 1,
    sakit: 1,
    alpa: 0,
  ),
  MataKuliah(
    kode: 'TI 508',
    nama: 'Kewirausahaan',
    dosen: 'Hendra Wijaya, M.M.',
    sks: 2,
    huruf: 'A',
    angka: 90,
    deskripsi: 'Pola pikir wirausaha, validasi ide bisnis, model bisnis, dan '
        'penyusunan rencana usaha berbasis teknologi.',
    hadir: 14,
    izin: 0,
    sakit: 0,
    alpa: 0,
  ),
];

const Map<String, double> bobotNilai = {
  'A': 4.0,
  'A-': 3.75,
  'B+': 3.5,
  'B': 3.0,
  'B-': 2.75,
  'C+': 2.5,
  'C': 2.0,
};

/// IPS semester 1 sampai 4 (dummy), dipakai untuk grafik tren dan IPK.
const List<double> ipsSebelumnya = [3.50, 3.56, 3.62, 3.64];

/// IPK = rata-rata IPS semester 1 sampai semester berjalan.
double hitungIpk() {
  final semua = [...ipsSebelumnya, hitungIps()];
  return semua.reduce((a, b) => a + b) / semua.length;
}

int get totalSks => dataMataKuliah.fold<int>(0, (a, m) => a + m.sks);

double hitungIps() {
  double poin = 0;
  for (final m in dataMataKuliah) {
    poin += (bobotNilai[m.huruf] ?? 0) * m.sks;
  }
  return poin / totalSks;
}

String format2(double nilai) => nilai.toStringAsFixed(2).replaceAll('.', ',');

// ----------------------------------------------------------------------- Buku

class Buku {
  final String judul;
  final String penulis;
  final String kategori;
  final int tahun;
  final int halaman;
  final String sinopsis;
  final Color warna;

  const Buku({
    required this.judul,
    required this.penulis,
    required this.kategori,
    required this.tahun,
    required this.halaman,
    required this.sinopsis,
    required this.warna,
  });
}

const List<Buku> dataBuku = [
  Buku(
    judul: 'Flutter untuk Pemula',
    penulis: 'Rina Kartika',
    kategori: 'Mobile',
    tahun: 2024,
    halaman: 320,
    sinopsis: 'Panduan langkah demi langkah membangun aplikasi pertama dengan '
        'Flutter, dari widget dasar sampai navigasi antar halaman.',
    warna: Color(0xFF14532D),
  ),
  Buku(
    judul: 'Desain Antarmuka Mobile',
    penulis: 'Dimas Prakoso',
    kategori: 'Mobile',
    tahun: 2023,
    halaman: 258,
    sinopsis: 'Prinsip tata letak, warna, tipografi, dan animasi agar aplikasi '
        'terlihat rapi dan nyaman dipakai.',
    warna: Color(0xFF3F6212),
  ),
  Buku(
    judul: 'Basis Data dalam Praktik',
    penulis: 'Nurul Hidayah',
    kategori: 'Basis Data',
    tahun: 2022,
    halaman: 410,
    sinopsis: 'Perancangan skema, SQL, indeks, dan optimasi query dengan '
        'banyak latihan studi kasus.',
    warna: Color(0xFF166534),
  ),
  Buku(
    judul: 'Dasar-Dasar Jaringan Komputer',
    penulis: 'Agus Salim',
    kategori: 'Jaringan',
    tahun: 2021,
    halaman: 365,
    sinopsis: 'Pengantar protokol, pengalamatan, dan perangkat jaringan dengan '
        'contoh konfigurasi nyata.',
    warna: Color(0xFF0F766E),
  ),
  Buku(
    judul: 'Rekayasa Perangkat Lunak Modern',
    penulis: 'Maya Anggraini',
    kategori: 'RPL',
    tahun: 2024,
    halaman: 392,
    sinopsis: 'Metode agile, pengelolaan kebutuhan, pengujian, dan praktik '
        'pengembangan tim.',
    warna: Color(0xFF4D9F5B),
  ),
  Buku(
    judul: 'Kecerdasan Buatan Praktis',
    penulis: 'Ilham Ramadhan',
    kategori: 'AI',
    tahun: 2023,
    halaman: 300,
    sinopsis: 'Pengenalan machine learning dengan contoh sederhana yang bisa '
        'langsung dicoba di laptop sendiri.',
    warna: Color(0xFF6B8E23),
  ),
  Buku(
    judul: 'Keamanan Aplikasi untuk Pemula',
    penulis: 'Sinta Maharani',
    kategori: 'Keamanan',
    tahun: 2022,
    halaman: 276,
    sinopsis: 'Mengenal kerentanan umum, autentikasi, dan cara menjaga data '
        'pengguna tetap aman.',
    warna: Color(0xFFCA8A04),
  ),
  Buku(
    judul: 'Memulai Usaha Digital',
    penulis: 'Yoga Pratama',
    kategori: 'Bisnis',
    tahun: 2025,
    halaman: 224,
    sinopsis: 'Cara menemukan masalah nyata, menguji ide, dan membangun produk '
        'digital pertama dengan modal kecil.',
    warna: Color(0xFF65A30D),
  ),
];

// --------------------------------------------------------------------- Jurnal

class Jurnal {
  final String judul;
  final String penulis;
  final int tahun;
  final String kategori;
  final String penerbit;
  final String abstrak;

  const Jurnal({
    required this.judul,
    required this.penulis,
    required this.tahun,
    required this.kategori,
    required this.penerbit,
    required this.abstrak,
  });
}

const List<Jurnal> dataJurnal = [
  Jurnal(
    judul: 'Perancangan Aplikasi Portal Akademik Berbasis Flutter',
    penulis: 'Rina Kartika, Dimas Prakoso',
    tahun: 2026,
    kategori: 'Mobile',
    penerbit: 'Jurnal Teknologi Informasi',
    abstrak: 'Penelitian ini merancang portal akademik mobile menggunakan '
        'Flutter. Hasil uji menunjukkan waktu muat halaman yang singkat '
        'dan tingkat kepuasan pengguna yang tinggi.',
  ),
  Jurnal(
    judul: 'Evaluasi Kegunaan Antarmuka Aplikasi Kampus',
    penulis: 'Nurul Hidayah',
    tahun: 2025,
    kategori: 'Mobile',
    penerbit: 'Jurnal Interaksi Manusia dan Komputer',
    abstrak: 'Evaluasi kegunaan dilakukan dengan metode System Usability Scale '
        'pada 60 mahasiswa. Navigasi bawah dinilai paling mudah dipelajari.',
  ),
  Jurnal(
    judul: 'Optimasi Query pada Basis Data Relasional',
    penulis: 'Agus Salim, Maya Anggraini',
    tahun: 2025,
    kategori: 'Basis Data',
    penerbit: 'Jurnal Sistem Informasi',
    abstrak: 'Penelitian membandingkan strategi pengindeksan pada tabel '
        'berukuran besar. Indeks gabungan mempercepat query hingga dua kali.',
  ),
  Jurnal(
    judul: 'Penerapan Machine Learning untuk Prediksi Kelulusan',
    penulis: 'Ilham Ramadhan',
    tahun: 2024,
    kategori: 'AI',
    penerbit: 'Jurnal Informatika',
    abstrak: 'Model pohon keputusan dilatih dari data nilai dan kehadiran '
        'mahasiswa untuk memperkirakan ketepatan waktu kelulusan.',
  ),
  Jurnal(
    judul: 'Analisis Performa Jaringan Nirkabel di Lingkungan Kampus',
    penulis: 'Bambang Saputra',
    tahun: 2024,
    kategori: 'Jaringan',
    penerbit: 'Jurnal Telekomunikasi',
    abstrak: 'Pengukuran kekuatan sinyal dan latensi dilakukan di lima gedung. '
        'Penempatan ulang titik akses meningkatkan cakupan secara merata.',
  ),
  Jurnal(
    judul: 'Penerapan Metode Agile pada Proyek Mahasiswa',
    penulis: 'Sinta Maharani, Yoga Pratama',
    tahun: 2023,
    kategori: 'RPL',
    penerbit: 'Jurnal Rekayasa Perangkat Lunak',
    abstrak: 'Studi kasus tiga kelompok proyek akhir yang memakai sprint '
        'mingguan. Komunikasi tim membaik dan jumlah cacat produk menurun.',
  ),
];

// --------------------------------------------------------------------- Jadwal

class SesiKuliah {
  final String jam;
  final int indeksMk;
  final String ruang;
  const SesiKuliah(this.jam, this.indeksMk, this.ruang);

  MataKuliah get mk => dataMataKuliah[indeksMk];
}

const List<String> daftarHari = [
  'Senin',
  'Selasa',
  'Rabu',
  'Kamis',
  'Jumat',
  'Sabtu',
];

const Map<String, List<SesiKuliah>> dataJadwal = {
  'Senin': [
    SesiKuliah('08.00 - 10.30', 2, 'Lab 1'),
    SesiKuliah('13.00 - 14.40', 7, 'R. 204'),
  ],
  'Selasa': [
    SesiKuliah('09.00 - 11.30', 0, 'Lab 2'),
    SesiKuliah('13.00 - 15.30', 4, 'Lab 1'),
  ],
  'Rabu': [
    SesiKuliah('08.00 - 10.30', 1, 'R. 203'),
    SesiKuliah('13.00 - 15.30', 3, 'Lab 3'),
  ],
  'Kamis': [
    SesiKuliah('08.00 - 10.30', 5, 'Lab 3'),
    SesiKuliah('13.00 - 14.40', 6, 'R. 101'),
  ],
  'Jumat': [
    SesiKuliah('13.00 - 15.30', 0, 'Lab 2'),
  ],
  'Sabtu': [
    SesiKuliah('09.00 - 10.40', 7, 'R. 204'),
  ],
};

// ---------------------------------------------------------------------- Tugas

class Tugas {
  final String judul;
  final String mk;
  final String tenggat; // format: "31 Okt 2026"
  bool selesai;
  Tugas(this.judul, this.mk, this.tenggat, {this.selesai = false});

  static const Map<String, int> _bulan = {
    'Jan': 1,
    'Feb': 2,
    'Mar': 3,
    'Apr': 4,
    'Mei': 5,
    'Jun': 6,
    'Jul': 7,
    'Agu': 8,
    'Sep': 9,
    'Okt': 10,
    'Nov': 11,
    'Des': 12,
  };

  /// Selisih hari dari hari ini ke tenggat (negatif = sudah lewat).
  int? get sisaHari {
    final bagian = tenggat.split(' ');
    if (bagian.length != 3) return null;
    final h = int.tryParse(bagian[0]);
    final b = _bulan[bagian[1]];
    final t = int.tryParse(bagian[2]);
    if (h == null || b == null || t == null) return null;
    final sekarang = DateTime.now();
    final hariIni = DateTime(sekarang.year, sekarang.month, sekarang.day);
    return DateTime(t, b, h).difference(hariIni).inDays;
  }

  /// Teks hitung mundur tenggat.
  String get labelSisa {
    final s = sisaHari;
    if (s == null) return tenggat;
    if (s < 0) return 'Lewat ${-s} hari';
    if (s == 0) return 'Hari ini';
    if (s == 1) return 'Besok';
    return 'Sisa $s hari';
  }
}

final List<Tugas> dataTugas = [
  Tugas(
      'Membangun aplikasi Borneo Campus', 'Pemrograman Mobile', '31 Okt 2026'),
  Tugas('Laporan studi kasus proyek perangkat lunak',
      'Manajemen Rekayasa Perangkat Lunak', '2 Nov 2026'),
  Tugas(
      'Rancangan topologi jaringan kampus', 'Jaringan Komputer', '3 Nov 2026'),
  Tugas('Latihan query SQL tingkat lanjut', 'Basis Data Lanjut', '26 Okt 2026',
      selesai: true),
  Tugas('Makalah enkripsi dan tanda tangan digital', 'Keamanan Informasi',
      '5 Nov 2026'),
  Tugas('Proposal ide usaha digital', 'Kewirausahaan', '7 Nov 2026'),
];

// ----------------------------------------------------------------- Pengumuman

class Pengumuman {
  final String judul;
  final String tanggal;
  final String kategori;
  final String penerbit;
  final String isi;
  const Pengumuman({
    required this.judul,
    required this.tanggal,
    required this.kategori,
    required this.penerbit,
    required this.isi,
  });
}

const List<Pengumuman> dataPengumuman = [
  Pengumuman(
    judul: 'Jadwal Ujian Tengah Semester Ganjil',
    tanggal: '26 Okt 2026',
    kategori: 'Akademik',
    penerbit: 'Bagian Akademik',
    isi: 'Ujian Tengah Semester dilaksanakan sesuai jadwal masing-masing '
        'mata kuliah. Mahasiswa diminta membawa kartu mahasiswa dan datang '
        '15 menit sebelum ujian dimulai. Ujian berbasis proyek mengikuti '
        'ketentuan dosen pengampu.',
  ),
  Pengumuman(
    judul: 'Pendaftaran Beasiswa Prestasi Semester Genap',
    tanggal: '24 Okt 2026',
    kategori: 'Beasiswa',
    penerbit: 'Bagian Kemahasiswaan',
    isi: 'Pendaftaran beasiswa prestasi dibuka hingga akhir November. '
        'Berkas yang dibutuhkan: transkrip nilai, surat keterangan aktif, '
        'dan portofolio kegiatan. Pendaftaran dilakukan melalui portal '
        'kemahasiswaan.',
  ),
  Pengumuman(
    judul: 'Lomba Aplikasi Mobile Tingkat Kampus',
    tanggal: '22 Okt 2026',
    kategori: 'Kegiatan',
    penerbit: 'Himpunan Mahasiswa TI',
    isi: 'Himpunan Mahasiswa TI mengadakan lomba aplikasi mobile terbuka '
        'untuk semua angkatan. Tim terdiri dari maksimal tiga orang. '
        'Pendaftaran gratis dan peserta terbaik mendapat sertifikat.',
  ),
  Pengumuman(
    judul: 'Perubahan Ruang Kuliah Basis Data Lanjut',
    tanggal: '20 Okt 2026',
    kategori: 'Akademik',
    penerbit: 'Bagian Akademik',
    isi: 'Kuliah Basis Data Lanjut hari Senin dipindahkan ke Lab 1 hingga '
        'pengumuman berikutnya karena perbaikan pendingin ruangan di Lab 2.',
  ),
  Pengumuman(
    judul: 'Libur Peringatan Hari Besar Nasional',
    tanggal: '18 Okt 2026',
    kategori: 'Umum',
    penerbit: 'Sekretariat Kampus',
    isi: 'Kegiatan perkuliahan diliburkan pada tanggal merah sesuai '
        'kalender akademik. Perkuliahan pengganti akan diatur oleh '
        'masing-masing dosen.',
  ),
];

// ---------------------------------------------------------------- Notifikasi

class Notifikasi {
  final String judul;
  final String isi;
  final String waktu;
  final IconData ikon;
  bool baru;
  Notifikasi(this.judul, this.isi, this.waktu, this.ikon, {this.baru = true});
}

final List<Notifikasi> dataNotifikasi = [
  Notifikasi(
      'Tugas hampir jatuh tempo',
      'Aplikasi Borneo Campus dikumpulkan paling lambat 31 Oktober.',
      '10 menit lalu',
      Icons.assignment_late_rounded),
  Notifikasi(
      'Nilai baru tersedia',
      'Nilai tugas Basis Data Lanjut sudah dipublikasikan.',
      '1 jam lalu',
      Icons.insights_rounded),
  Notifikasi(
      'Pengumuman baru',
      'Jadwal Ujian Tengah Semester Ganjil telah terbit.',
      '3 jam lalu',
      Icons.campaign_rounded),
  Notifikasi(
      'Presensi tercatat',
      'Kehadiran Kecerdasan Buatan hari ini sudah dicatat.',
      'Kemarin',
      Icons.fact_check_rounded,
      baru: false),
  Notifikasi(
      'Pesan dari Dosen Wali',
      'Silakan isi rencana studi sebelum akhir pekan.',
      'Kemarin',
      Icons.mail_rounded,
      baru: false),
  Notifikasi('Pembaruan aplikasi', 'Borneo Campus v1.0.0 siap dipakai.',
      '2 hari lalu', Icons.system_update_rounded,
      baru: false),
];

// ------------------------------------------------------------------ Aktivitas

class Aktivitas {
  final String kelompok;
  final IconData ikon;
  final String judul;
  final String detail;
  final String waktu;
  const Aktivitas(
      this.kelompok, this.ikon, this.judul, this.detail, this.waktu);
}

const List<Aktivitas> dataAktivitas = [
  Aktivitas('Hari ini', Icons.fact_check_rounded, 'Presensi tercatat',
      'Kecerdasan Buatan, Lab 3', '08.05'),
  Aktivitas('Hari ini', Icons.menu_book_rounded, 'Membaca pengumuman',
      'Jadwal Ujian Tengah Semester Ganjil', '07.40'),
  Aktivitas('Kemarin', Icons.upload_file_rounded, 'Mengumpulkan tugas',
      'Latihan query SQL tingkat lanjut', '20.15'),
  Aktivitas('Kemarin', Icons.insights_rounded, 'Nilai diperbarui',
      'Basis Data Lanjut mendapat nilai 82', '14.30'),
  Aktivitas('Minggu ini', Icons.chat_bubble_rounded, 'Berdiskusi di grup',
      'Grup Kelas 3A membahas jadwal kelompok', 'Senin'),
  Aktivitas('Minggu ini', Icons.auto_stories_rounded, 'Membuka buku',
      'Flutter untuk Pemula', 'Senin'),
  Aktivitas('Minggu ini', Icons.article_rounded, 'Membaca jurnal',
      'Perancangan Aplikasi Portal Akademik Berbasis Flutter', 'Minggu'),
];

// ----------------------------------------------------------------------- Pesan

class Pesan {
  final bool dariSaya;
  final String teks;
  final String jam;
  const Pesan(this.dariSaya, this.teks, this.jam);
}

class Percakapan {
  final String nama;
  final String peran;
  final List<Pesan> pesan;
  int belumDibaca;
  Percakapan(this.nama, this.peran, this.pesan, {this.belumDibaca = 0});
}

final List<Percakapan> dataPercakapan = [
  Percakapan(
    'Grup Kelas 3A',
    'Grup angkatan',
    [
      const Pesan(
          false, 'Teman-teman, jangan lupa kumpulkan UTS Mobile.', '09.10'),
      const Pesan(true, 'Siap, sedang finalisasi laporan.', '09.12'),
      const Pesan(false, 'Batas pengumpulan lewat Edlink ya.', '09.15'),
    ],
    belumDibaca: 2,
  ),
  Percakapan(
    'Dosen Pemrograman Mobile',
    'Dosen pengampu',
    [
      const Pesan(true, 'Selamat pagi, Pak. Izin bertanya soal format laporan.',
          '08.00'),
      const Pesan(false, 'Pagi. Ikuti susunan yang ada di soal ya.', '08.20'),
    ],
  ),
  Percakapan(
    'Dosen Wali',
    'Dosen wali',
    [
      const Pesan(
          false, 'Silakan isi rencana studi sebelum akhir pekan.', 'Kemarin'),
    ],
    belumDibaca: 1,
  ),
  Percakapan(
    'Admin Prodi',
    'Administrasi',
    [
      const Pesan(false, 'Jadwal ujian sudah diunggah di portal.', 'Senin'),
    ],
  ),
  Percakapan(
    'Teman Kelompok',
    'Kelompok proyek',
    [
      const Pesan(
          true, 'Nanti sore kita kerja bareng di perpustakaan?', 'Senin'),
      const Pesan(false, 'Boleh, jam 4 ya.', 'Senin'),
    ],
  ),
];

// ----------------------------------------------------------------------- Menu

class MenuAkademik {
  final String judul;
  final IconData ikon;
  final Color warna;
  final String deskripsi;
  const MenuAkademik(this.judul, this.ikon, this.warna, this.deskripsi);
}

const List<MenuAkademik> dataMenu = [
  MenuAkademik('Mata Kuliah', Icons.menu_book_rounded, Color(0xFF14532D),
      'Daftar mata kuliah, SKS, dan dosen'),
  MenuAkademik('Nilai', Icons.insights_rounded, Color(0xFF3F6212),
      'IPS, IPK, dan grafik nilai'),
  MenuAkademik('Buku', Icons.auto_stories_rounded, Color(0xFF4D9F5B),
      'Buku referensi perkuliahan'),
  MenuAkademik('Jurnal', Icons.article_rounded, Color(0xFF166534),
      'Jurnal ilmiah dan abstraknya'),
  MenuAkademik('Jadwal', Icons.calendar_month_rounded, Color(0xFFCA8A04),
      'Jadwal kuliah Senin sampai Sabtu'),
  MenuAkademik('Tugas', Icons.assignment_turned_in_rounded, Color(0xFF65A30D),
      'Daftar tugas dan tenggatnya'),
  MenuAkademik('Presensi', Icons.fact_check_rounded, Color(0xFF0F766E),
      'Rekap kehadiran tiap mata kuliah'),
  MenuAkademik('Pengumuman', Icons.campaign_rounded, Color(0xFF6B8E23),
      'Kabar terbaru dari kampus'),
];

/// Jam sekarang dalam format 08.05.
String jamSekarang() {
  final n = DateTime.now();
  return '${n.hour.toString().padLeft(2, '0')}.${n.minute.toString().padLeft(2, '0')}';
}
