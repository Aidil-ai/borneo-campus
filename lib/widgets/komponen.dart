import 'package:flutter/material.dart';

import '../data/data_app.dart';
import '../theme/tema.dart';

/// Motif zigzag terinspirasi anyaman Dayak, dipakai sebagai hiasan latar.
class MotifPainter extends CustomPainter {
  final Color warna;
  const MotifPainter(this.warna);

  @override
  void paint(Canvas canvas, Size size) {
    final cat = Paint()
      ..color = warna
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.4;
    const jarak = 24.0;
    for (double y = 8; y < size.height + jarak; y += jarak) {
      final jalur = Path()..moveTo(0, y);
      var atas = true;
      for (double x = jarak / 2; x <= size.width + jarak; x += jarak / 2) {
        jalur.lineTo(x, atas ? y - 7 : y + 7);
        atas = !atas;
      }
      canvas.drawPath(jalur, cat);
    }
  }

  @override
  bool shouldRepaint(covariant MotifPainter lama) => lama.warna != warna;
}

/// Logo aplikasi: daun di atas bentuk kartu khas Borneo Campus.
class LogoBorneo extends StatelessWidget {
  final double ukuran;
  final bool terang;
  const LogoBorneo({super.key, this.ukuran = 56, this.terang = false});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: ukuran,
      height: ukuran,
      decoration: BoxDecoration(
        color: terang ? Warna.aksen : Warna.primer,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(ukuran * 0.5),
          topRight: Radius.circular(ukuran * 0.16),
          bottomLeft: Radius.circular(ukuran * 0.16),
          bottomRight: Radius.circular(ukuran * 0.5),
        ),
      ),
      child: Icon(
        Icons.eco_rounded,
        size: ukuran * 0.56,
        color: terang ? Warna.primer : Warna.aksen,
      ),
    );
  }
}

/// Kartu dasar dengan bentuk asimetris dan bayangan hijau lembut.
class KartuBorneo extends StatelessWidget {
  final Widget child;
  final EdgeInsets padding;
  final EdgeInsets margin;
  final VoidCallback? onTap;
  final Color warna;

  const KartuBorneo({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(16),
    this.margin = const EdgeInsets.only(bottom: 12),
    this.onTap,
    this.warna = Colors.white,
  });

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween<double>(begin: 0, end: 1),
      duration: const Duration(milliseconds: 420),
      curve: Curves.easeOutCubic,
      builder: (context, v, anak) => Opacity(
        opacity: v.clamp(0.0, 1.0).toDouble(),
        child: Transform.translate(offset: Offset(0, (1 - v) * 18), child: anak),
      ),
      child: Padding(
        padding: margin,
        child: Container(
          decoration: BoxDecoration(
            color: warna,
            borderRadius: Tema.radiusKartu,
            boxShadow: [
              BoxShadow(
                color: Warna.primer.withOpacity(0.10),
                blurRadius: 18,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: Material(
            color: Colors.transparent,
            child: InkWell(
              borderRadius: Tema.radiusKartu,
              onTap: onTap,
              child: Padding(padding: padding, child: child),
            ),
          ),
        ),
      ),
    );
  }
}

/// Kerangka halaman dengan AppBar hijau melengkung.
class HalamanBorneo extends StatelessWidget {
  final String judul;
  final Widget child;
  final List<Widget>? aksi;
  final PreferredSizeWidget? bawah;
  final Widget? fab;

  const HalamanBorneo({
    super.key,
    required this.judul,
    required this.child,
    this.aksi,
    this.bawah,
    this.fab,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(judul, style: Tema.judul(19, warna: Colors.white)),
        backgroundColor: Warna.primer,
        foregroundColor: Colors.white,
        surfaceTintColor: Colors.transparent,
        actions: aksi,
        bottom: bawah,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(bottom: Radius.circular(24)),
        ),
      ),
      body: child,
      floatingActionButton: fab,
    );
  }
}

/// Banner ringkasan hijau dengan motif di bagian atas halaman daftar.
class BannerRingkas extends StatelessWidget {
  final String judul;
  final String sub;
  final IconData ikon;

  const BannerRingkas({
    super.key,
    required this.judul,
    required this.sub,
    required this.ikon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: const BoxDecoration(
        gradient: LinearGradient(colors: [Warna.primer, Warna.sekunder]),
        borderRadius: Tema.radiusKartu,
      ),
      child: ClipRRect(
        borderRadius: Tema.radiusKartu,
        child: Stack(
          children: [
            Positioned.fill(
              child: CustomPaint(
                painter: MotifPainter(Colors.white.withOpacity(0.08)),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(18),
              child: Row(
                children: [
                  Container(
                    width: 46,
                    height: 46,
                    decoration: const BoxDecoration(
                      color: Warna.aksen,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(ikon, color: Warna.primer),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(judul, style: Tema.judul(17, warna: Colors.white)),
                        const SizedBox(height: 3),
                        Text(sub, style: Tema.isi(13, warna: Colors.white70)),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Label kecil berwarna (kategori, status, SKS, dll).
class Lencana extends StatelessWidget {
  final String teks;
  final Color warna;
  const Lencana(this.teks, {super.key, this.warna = Warna.primer});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: warna.withOpacity(0.14),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(teks,
          style: Tema.isi(12, warna: warna, tebal: FontWeight.w800)),
    );
  }
}

class AvatarInisial extends StatelessWidget {
  final String nama;
  final double radius;
  const AvatarInisial(this.nama, {super.key, this.radius = 24});

  @override
  Widget build(BuildContext context) {
    return CircleAvatar(
      radius: radius,
      backgroundColor: Warna.hijauMuda,
      child: Text(
        nama.isEmpty ? '?' : nama[0].toUpperCase(),
        style: Tema.judul(radius * 0.8, warna: Warna.primer),
      ),
    );
  }
}

/// Foto profil dengan bingkai emas. Ganti file assets/images/foto_profil.png.
class FotoProfil extends StatelessWidget {
  final double ukuran;
  const FotoProfil({super.key, this.ukuran = 110});

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.only(
      topLeft: Radius.circular(ukuran * 0.42),
      topRight: Radius.circular(ukuran * 0.12),
      bottomLeft: Radius.circular(ukuran * 0.12),
      bottomRight: Radius.circular(ukuran * 0.42),
    );
    return Container(
      width: ukuran,
      height: ukuran,
      padding: const EdgeInsets.all(3),
      decoration: BoxDecoration(color: Warna.aksen, borderRadius: radius),
      child: ClipRRect(
        borderRadius: radius,
        child: Image.asset(
          Profil.foto,
          fit: BoxFit.cover,
          errorBuilder: (context, error, stack) => Container(
            color: Warna.hijauMuda,
            child: const Icon(Icons.person_rounded,
                size: 48, color: Warna.primer),
          ),
        ),
      ),
    );
  }
}

class JudulBagian extends StatelessWidget {
  final String teks;
  final Widget? aksi;
  const JudulBagian(this.teks, {super.key, this.aksi});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        children: [
          Expanded(child: Text(teks, style: Tema.judul(17))),
          if (aksi != null) aksi!,
        ],
      ),
    );
  }
}

class BarisInfo extends StatelessWidget {
  final String label;
  final String nilai;
  const BarisInfo(this.label, this.nilai, {super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 7),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 116,
            child: Text(label, style: Tema.isi(13, warna: Warna.teksAbu)),
          ),
          Expanded(
            child: Text(nilai, style: Tema.isi(14, tebal: FontWeight.w700)),
          ),
        ],
      ),
    );
  }
}

/// Buka halaman dengan transisi geser + pudar.
Future<T?> buka<T>(BuildContext context, Widget halaman) {
  return Navigator.of(context).push<T>(
    PageRouteBuilder<T>(
      transitionDuration: const Duration(milliseconds: 320),
      pageBuilder: (_, __, ___) => halaman,
      transitionsBuilder: (_, anim, __, child) {
        final geser = Tween<Offset>(
          begin: const Offset(0.08, 0),
          end: Offset.zero,
        ).animate(CurvedAnimation(parent: anim, curve: Curves.easeOutCubic));
        return FadeTransition(
          opacity: anim,
          child: SlideTransition(position: geser, child: child),
        );
      },
    ),
  );
}

void tampilPesan(BuildContext context, String teks) {
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(
      SnackBar(
        content: Text(teks, style: Tema.isi(14, warna: Colors.white)),
        behavior: SnackBarBehavior.floating,
        backgroundColor: Warna.primer,
      ),
    );
}
