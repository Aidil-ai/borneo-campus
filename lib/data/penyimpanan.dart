import 'package:shared_preferences/shared_preferences.dart';

import 'data_app.dart';

/// Penyimpanan lokal sederhana (shared_preferences) agar data tidak hilang
/// setelah aplikasi ditutup: status tugas, daftar baca, dan riwayat presensi QR.
class Simpanan {
  static SharedPreferences? _prefs;

  static final Set<String> favoritBuku = {};
  static final Set<String> favoritJurnal = {};

  /// Format tiap item: "kode|nama mata kuliah|jam".
  static final List<String> riwayatScan = [];

  static Future<void> muat() async {
    try {
      final p = await SharedPreferences.getInstance();
      _prefs = p;

      final selesai = p.getStringList('tugas_selesai');
      if (selesai != null) {
        for (final t in dataTugas) {
          t.selesai = selesai.contains(t.judul);
        }
      }
      favoritBuku.addAll(p.getStringList('fav_buku') ?? <String>[]);
      favoritJurnal.addAll(p.getStringList('fav_jurnal') ?? <String>[]);
      riwayatScan.addAll(p.getStringList('riwayat_scan') ?? <String>[]);
      for (final m in dataMataKuliah) {
        m.hadir += p.getInt('scan_${m.kode}') ?? 0;
      }
    } catch (_) {
      // Jika penyimpanan gagal, aplikasi tetap jalan memakai data bawaan.
    }
  }

  static Future<void> simpanTugas() async {
    try {
      await _prefs?.setStringList(
        'tugas_selesai',
        dataTugas.where((t) => t.selesai).map((t) => t.judul).toList(),
      );
    } catch (_) {}
  }

  /// Mengembalikan true jika buku kini menjadi favorit.
  static bool ubahFavoritBuku(String judul) {
    final baru = favoritBuku.add(judul);
    if (!baru) favoritBuku.remove(judul);
    _simpanSet('fav_buku', favoritBuku);
    return baru;
  }

  static bool ubahFavoritJurnal(String judul) {
    final baru = favoritJurnal.add(judul);
    if (!baru) favoritJurnal.remove(judul);
    _simpanSet('fav_jurnal', favoritJurnal);
    return baru;
  }

  static Future<void> _simpanSet(String kunci, Set<String> isi) async {
    try {
      await _prefs?.setStringList(kunci, isi.toList());
    } catch (_) {}
  }

  /// Mencatat satu presensi QR dan menambah jumlah hadir mata kuliah.
  static Future<void> catatScan(MataKuliah m) async {
    m.hadir += 1;
    riwayatScan.insert(0, '${m.kode}|${m.nama}|${jamSekarang()}');
    try {
      final p = _prefs;
      if (p == null) return;
      await p.setInt('scan_${m.kode}', (p.getInt('scan_${m.kode}') ?? 0) + 1);
      await p.setStringList('riwayat_scan', riwayatScan);
    } catch (_) {}
  }
}
