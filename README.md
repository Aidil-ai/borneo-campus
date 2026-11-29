# Borneo Campus

Borneo Campus adalah aplikasi portal mahasiswa berbasis mobile yang dikembangkan dengan framework Flutter. Aplikasi ini membantu mahasiswa mengakses informasi akademik dalam satu tempat, mulai dari mata kuliah, nilai, buku, jurnal, jadwal, tugas, presensi, hingga pengumuman kampus. Tampilannya bernuansa hutan Kalimantan dengan palet warna hijau dan kuning emas, serta motif zigzag yang terinspirasi anyaman khas Dayak. Aplikasi ini dibuat untuk UTS Pemrograman Mobile dan dikembangkan lebih lanjut pada Tugas Lanjutan #12.

## Identitas

| Keterangan | Isi |
|---|---|
| Nama | Aidil |
| NIM | 24021095 |
| Kelas | 3 A |
| Program Studi | D3 Teknologi Informasi |
| Dosen Pengampu | Hermanto, S.Kom, M.Kom |
| Kampus | Politeknik 'Aisyiyah Pontianak |
| Tahun Akademik | 2026/2027 |

## Fitur

| Bagian | Isi |
|---|---|
| Halaman awal | Splash Screen, Onboarding, dan Login |
| Navigasi bawah | Beranda, Aktivitas, Pesan, dan Profil |
| Menu akademik | Mata Kuliah, Nilai, Buku, Jurnal, Jadwal, Tugas, Presensi, Pengumuman |
| Pendukung | Pencarian, Notifikasi, Lihat Semua Menu, Scan QR Presensi, Daftar Baca Saya, Biodata Aplikasi |
| Penyimpanan | Status tugas dan daftar baca disimpan dengan shared_preferences |

## Pengembangan Tugas #12

| Menu | Teknik | Perubahan |
|---|---|---|
| Tugas | Checkbox, setState, filter chip | Tandai selesai lewat checkbox, filter Semua / Belum / Selesai |
| Jurnal | TextField, where(), chip kategori | Pencarian judul atau penulis digabung dengan filter kategori |
| Nilai | fl_chart (BarChart) | Grafik batang nilai dengan sumbu dan tooltip |

## Tema

| Peran | Kode HEX |
|---|---|
| Primary (hijau hutan) | #14532D |
| Secondary (hijau daun) | #4D9F5B |
| Accent (kuning emas) | #FACC15 |
| Latar | #F6FAEF |

Font: Plus Jakarta Sans untuk judul dan Nunito untuk isi.

## Package

| Package | Fungsi |
|---|---|
| google_fonts | Font aplikasi |
| fl_chart | Grafik nilai |
| shared_preferences | Penyimpanan data lokal |

## Cara Menjalankan

### Lewat FlutLab
1. Buka https://flutlab.io dan login.
2. Buat project Flutter baru.
3. Salin folder `lib`, folder `assets`, dan file `pubspec.yaml` dari repositori ini ke project tersebut. Ganti file yang sudah ada.
4. Tunggu proses pengunduhan package selesai, lalu klik tombol **Run**.

### Lewat VS Code di komputer atau laptop
1. Pasang Flutter SDK dan VS Code (dengan ekstensi Flutter).
2. Unduh repositori ini: klik **Code**, lalu **Download ZIP**, dan ekstrak. Atau jalankan `git clone https://github.com/Aidil-ai/borneo-campus.git`.
3. Buka folder project di VS Code.
4. Buka terminal dan jalankan `flutter pub get`.
5. Jalankan `flutter run -d chrome` untuk membuka di browser. Untuk emulator atau HP, jalankan `flutter run`.

## Riwayat Versi

Riwayat commit menunjukkan versi UTS (commit pertama) dan perubahan Tugas #12 (commit terakhir).
