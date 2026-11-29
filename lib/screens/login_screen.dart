import 'package:flutter/material.dart';

import '../data/data_app.dart';
import '../theme/tema.dart';
import '../widgets/komponen.dart';
import 'utama_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _form = GlobalKey<FormState>();
  final _id = TextEditingController();
  final _sandi = TextEditingController();
  bool _sembunyi = true;

  @override
  void dispose() {
    _id.dispose();
    _sandi.dispose();
    super.dispose();
  }

  void _masuk() {
    if (!_form.currentState!.validate()) return;
    Navigator.of(context).pushAndRemoveUntil(
      PageRouteBuilder(
        transitionDuration: const Duration(milliseconds: 450),
        pageBuilder: (_, __, ___) => const UtamaScreen(),
        transitionsBuilder: (_, anim, __, child) =>
            FadeTransition(opacity: anim, child: child),
      ),
      (rute) => false,
    );
  }

  InputDecoration _hias(String label, IconData ikon, {Widget? akhir}) {
    return InputDecoration(
      labelText: label,
      labelStyle: Tema.isi(14, warna: Warna.teksAbu),
      prefixIcon: Icon(ikon, color: Warna.primer),
      suffixIcon: akhir,
      filled: true,
      fillColor: Warna.hijauMuda,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide.none,
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: const BorderSide(color: Warna.primer, width: 1.6),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Header hijau melengkung dengan logo
            Container(
              width: double.infinity,
              decoration: const BoxDecoration(
                color: Warna.primer,
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(56),
                  bottomRight: Radius.circular(12),
                ),
              ),
              child: ClipRRect(
                borderRadius: const BorderRadius.only(
                  bottomLeft: Radius.circular(56),
                  bottomRight: Radius.circular(12),
                ),
                child: Stack(
                  children: [
                    Positioned.fill(
                      child: CustomPaint(
                        painter: MotifPainter(Colors.white.withOpacity(0.07)),
                      ),
                    ),
                    SafeArea(
                      bottom: false,
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(28, 40, 28, 76),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const LogoBorneo(ukuran: 64, terang: true),
                            const SizedBox(height: 20),
                            Text('Selamat datang di',
                                style: Tema.isi(15, warna: Colors.white70)),
                            const SizedBox(height: 2),
                            Text(Profil.namaApp,
                                style: Tema.judul(30, warna: Colors.white)),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Kartu form yang menimpa header
            Transform.translate(
              offset: const Offset(0, -44),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: KartuBorneo(
                  padding: const EdgeInsets.all(22),
                  child: Form(
                    key: _form,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Masuk', style: Tema.judul(22)),
                        const SizedBox(height: 4),
                        Text('Gunakan NIM atau email kampusmu.',
                            style: Tema.isi(13, warna: Warna.teksAbu)),
                        const SizedBox(height: 20),
                        TextFormField(
                          controller: _id,
                          style: Tema.isi(15),
                          keyboardType: TextInputType.emailAddress,
                          textInputAction: TextInputAction.next,
                          decoration: _hias('NIM atau email',
                              Icons.badge_outlined),
                          validator: (v) => (v == null || v.trim().isEmpty)
                              ? 'NIM atau email wajib diisi'
                              : null,
                        ),
                        const SizedBox(height: 14),
                        TextFormField(
                          controller: _sandi,
                          style: Tema.isi(15),
                          obscureText: _sembunyi,
                          onFieldSubmitted: (_) => _masuk(),
                          decoration: _hias(
                            'Password',
                            Icons.lock_outline_rounded,
                            akhir: IconButton(
                              tooltip: _sembunyi
                                  ? 'Tampilkan password'
                                  : 'Sembunyikan password',
                              icon: Icon(
                                _sembunyi
                                    ? Icons.visibility_off_outlined
                                    : Icons.visibility_outlined,
                                color: Warna.teksAbu,
                              ),
                              onPressed: () =>
                                  setState(() => _sembunyi = !_sembunyi),
                            ),
                          ),
                          validator: (v) => (v == null || v.isEmpty)
                              ? 'Password wajib diisi'
                              : null,
                        ),
                        Align(
                          alignment: Alignment.centerRight,
                          child: TextButton(
                            onPressed: () => tampilPesan(context,
                                'Hubungi admin prodi untuk mengatur ulang password.'),
                            child: Text('Lupa password?',
                                style: Tema.isi(13,
                                    warna: Warna.primer,
                                    tebal: FontWeight.w700)),
                          ),
                        ),
                        const SizedBox(height: 6),
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            onPressed: _masuk,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Warna.primer,
                              foregroundColor: Colors.white,
                              padding: const EdgeInsets.symmetric(vertical: 15),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(16),
                              ),
                            ),
                            child: Text('Masuk',
                                style: Tema.judul(16, warna: Colors.white)),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            Text('Mode demo: isi NIM dan password apa saja.',
                style: Tema.isi(12, warna: Warna.teksAbu)),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}
