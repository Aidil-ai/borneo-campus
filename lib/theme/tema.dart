import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Palet Borneo Campus (cantumkan kode HEX ini di laporan).
class Warna {
  static const Color primer = Color(0xFF14532D); // hijau hutan
  static const Color sekunder = Color(0xFF4D9F5B); // hijau daun
  static const Color aksen = Color(0xFFFACC15); // kuning emas
  static const Color latar = Color(0xFFF6FAEF); // krem hijau pucat
  static const Color teks = Color(0xFF10261A);
  static const Color teksAbu = Color(0xFF5F7467);
  static const Color garis = Color(0xFFDCE8D3);
  static const Color hijauMuda = Color(0xFFE3F1DB);
  static const Color kuningTua = Color(0xFFCA8A04);
  static const Color merah = Color(0xFFB3261E);
}

class Tema {
  /// Bentuk kartu khas: sudut besar di kiri-atas dan kanan-bawah.
  static const BorderRadius radiusKartu = BorderRadius.only(
    topLeft: Radius.circular(28),
    topRight: Radius.circular(10),
    bottomLeft: Radius.circular(10),
    bottomRight: Radius.circular(28),
  );

  /// Font judul: Plus Jakarta Sans.
  static TextStyle judul(double ukuran, {Color warna = Warna.teks}) {
    return GoogleFonts.plusJakartaSans(
      fontSize: ukuran,
      fontWeight: FontWeight.w800,
      color: warna,
      height: 1.2,
    );
  }

  /// Font isi: Nunito.
  static TextStyle isi(
    double ukuran, {
    Color warna = Warna.teks,
    FontWeight tebal = FontWeight.w500,
  }) {
    return GoogleFonts.nunito(
      fontSize: ukuran,
      fontWeight: tebal,
      color: warna,
      height: 1.35,
    );
  }

  static ThemeData get data {
    final dasar = ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: Warna.primer,
        primary: Warna.primer,
        secondary: Warna.sekunder,
      ),
      scaffoldBackgroundColor: Warna.latar,
    );
    return dasar.copyWith(
      textTheme: GoogleFonts.nunitoTextTheme(dasar.textTheme),
    );
  }
}
