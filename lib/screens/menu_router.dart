import 'package:flutter/material.dart';

import 'buku_screen.dart';
import 'jadwal_screen.dart';
import 'jurnal_screen.dart';
import 'mata_kuliah_screen.dart';
import 'nilai_screen.dart';
import 'pengumuman_screen.dart';
import 'presensi_screen.dart';
import 'tugas_screen.dart';

/// Menentukan halaman yang dibuka dari judul menu akademik.
Widget halamanMenu(String judul) {
  switch (judul) {
    case 'Mata Kuliah':
      return const MataKuliahScreen();
    case 'Nilai':
      return const NilaiScreen();
    case 'Buku':
      return const BukuScreen();
    case 'Jurnal':
      return const JurnalScreen();
    case 'Jadwal':
      return const JadwalScreen();
    case 'Tugas':
      return const TugasScreen();
    case 'Presensi':
      return const PresensiScreen();
    default:
      return const PengumumanScreen();
  }
}
