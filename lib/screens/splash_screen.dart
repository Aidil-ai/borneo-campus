import 'package:flutter/material.dart';

import '../data/data_app.dart';
import '../theme/tema.dart';
import '../widgets/komponen.dart';
import 'onboarding_screen.dart';

/// Splash 3 detik: logo membesar (scale), lalu teks muncul (fade + slide).
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _kontrol;
  late final Animation<double> _skala;
  late final Animation<double> _teks;

  @override
  void initState() {
    super.initState();
    _kontrol = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2200),
    );
    _skala = CurvedAnimation(
      parent: _kontrol,
      curve: const Interval(0.0, 0.55, curve: Curves.easeOutBack),
    );
    _teks = CurvedAnimation(
      parent: _kontrol,
      curve: const Interval(0.45, 1.0, curve: Curves.easeOut),
    );
    _kontrol.forward();

    Future.delayed(const Duration(milliseconds: 3000), () {
      if (!mounted) return;
      Navigator.of(context).pushReplacement(
        PageRouteBuilder(
          transitionDuration: const Duration(milliseconds: 500),
          pageBuilder: (_, __, ___) => const OnboardingScreen(),
          transitionsBuilder: (_, anim, __, child) =>
              FadeTransition(opacity: anim, child: child),
        ),
      );
    });
  }

  @override
  void dispose() {
    _kontrol.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Warna.primer,
      body: Stack(
        children: [
          Positioned.fill(
            child: CustomPaint(
              painter: MotifPainter(Colors.white.withOpacity(0.07)),
            ),
          ),
          Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                ScaleTransition(
                  scale: _skala,
                  child: const LogoBorneo(ukuran: 112, terang: true),
                ),
                const SizedBox(height: 26),
                FadeTransition(
                  opacity: _teks,
                  child: SlideTransition(
                    position: Tween<Offset>(
                      begin: const Offset(0, 0.3),
                      end: Offset.zero,
                    ).animate(_teks),
                    child: Column(
                      children: [
                        Text(Profil.namaApp,
                            style: Tema.judul(32, warna: Colors.white)),
                        const SizedBox(height: 6),
                        Text('Portal mahasiswa dari tanah Borneo',
                            style: Tema.isi(14, warna: Colors.white70)),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          Positioned(
            bottom: 36,
            left: 0,
            right: 0,
            child: FadeTransition(
              opacity: _teks,
              child: Text(
                Profil.versi,
                textAlign: TextAlign.center,
                style: Tema.isi(13, warna: Colors.white54),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
