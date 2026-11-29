import 'package:flutter/material.dart';

import '../theme/tema.dart';
import '../widgets/komponen.dart';
import 'login_screen.dart';

class _Slide {
  final IconData ikon;
  final String judul;
  final String isi;
  const _Slide(this.ikon, this.judul, this.isi);
}

const List<_Slide> _slide = [
  _Slide(Icons.dashboard_rounded, 'Semua info kuliah\ndi satu tempat',
      'Jadwal, nilai, dan pengumuman kampus bisa kamu buka kapan saja dari genggaman.'),
  _Slide(Icons.task_alt_rounded, 'Pantau tugas\ndan kehadiran',
      'Lihat hitung mundur tenggat dan catat presensi dengan memindai kode QR.'),
  _Slide(Icons.auto_stories_rounded, 'Baca dan simpan\nbahan belajar',
      'Cari buku dan jurnal, lalu simpan favoritmu ke daftar baca.'),
];

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final _kontrol = PageController();
  int _indeks = 0;

  @override
  void dispose() {
    _kontrol.dispose();
    super.dispose();
  }

  void _keLogin() {
    Navigator.of(context).pushReplacement(
      PageRouteBuilder(
        transitionDuration: const Duration(milliseconds: 450),
        pageBuilder: (_, __, ___) => const LoginScreen(),
        transitionsBuilder: (_, anim, __, child) =>
            FadeTransition(opacity: anim, child: child),
      ),
    );
  }

  void _lanjut() {
    if (_indeks == _slide.length - 1) {
      _keLogin();
    } else {
      _kontrol.nextPage(
        duration: const Duration(milliseconds: 350),
        curve: Curves.easeOut,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final terakhir = _indeks == _slide.length - 1;
    return Scaffold(
      backgroundColor: Warna.primer,
      body: Stack(
        children: [
          Positioned.fill(
            child: CustomPaint(
              painter: MotifPainter(Colors.white.withOpacity(0.06)),
            ),
          ),
          SafeArea(
            child: Column(
              children: [
                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton(
                    onPressed: _keLogin,
                    child: Text('Lewati',
                        style: Tema.isi(14,
                            warna: Colors.white70, tebal: FontWeight.w800)),
                  ),
                ),
                Expanded(
                  child: PageView.builder(
                    controller: _kontrol,
                    itemCount: _slide.length,
                    onPageChanged: (i) => setState(() => _indeks = i),
                    itemBuilder: (context, i) {
                      final s = _slide[i];
                      return Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 32),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Container(
                              width: 150,
                              height: 150,
                              decoration: const BoxDecoration(
                                color: Warna.aksen,
                                borderRadius: BorderRadius.only(
                                  topLeft: Radius.circular(75),
                                  topRight: Radius.circular(24),
                                  bottomLeft: Radius.circular(24),
                                  bottomRight: Radius.circular(75),
                                ),
                              ),
                              child: Icon(s.ikon,
                                  size: 70, color: Warna.primer),
                            ),
                            const SizedBox(height: 40),
                            Text(s.judul,
                                textAlign: TextAlign.center,
                                style: Tema.judul(26, warna: Colors.white)),
                            const SizedBox(height: 14),
                            Text(s.isi,
                                textAlign: TextAlign.center,
                                style:
                                    Tema.isi(15, warna: Colors.white70)),
                          ],
                        ),
                      );
                    },
                  ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    for (var i = 0; i < _slide.length; i++)
                      AnimatedContainer(
                        duration: const Duration(milliseconds: 250),
                        margin: const EdgeInsets.symmetric(horizontal: 4),
                        width: i == _indeks ? 28 : 8,
                        height: 8,
                        decoration: BoxDecoration(
                          color: i == _indeks ? Warna.aksen : Colors.white30,
                          borderRadius: BorderRadius.circular(4),
                        ),
                      ),
                  ],
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(32, 24, 32, 28),
                  child: SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: _lanjut,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Warna.aksen,
                        foregroundColor: Warna.primer,
                        padding: const EdgeInsets.symmetric(vertical: 15),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                      child: Text(terakhir ? 'Mulai' : 'Lanjut',
                          style: Tema.judul(16, warna: Warna.primer)),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
