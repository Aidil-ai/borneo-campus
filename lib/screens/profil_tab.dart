import 'package:flutter/material.dart';

import '../data/data_app.dart';
import '../theme/tema.dart';
import '../widgets/komponen.dart';
import 'biodata_screen.dart';
import 'daftar_baca_screen.dart';
import 'login_screen.dart';

class ProfilTab extends StatelessWidget {
  const ProfilTab({super.key});

  static const _lengkung = BorderRadius.only(
    bottomLeft: Radius.circular(44),
    bottomRight: Radius.circular(12),
  );

  void _dialogLogout(BuildContext context) {
    showDialog<void>(
      context: context,
      builder: (dialog) => AlertDialog(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: Tema.radiusKartu),
        icon: const Icon(Icons.logout_rounded, color: Warna.primer, size: 32),
        title: Text('Keluar dari akun?',
            textAlign: TextAlign.center, style: Tema.judul(18)),
        content: Text('Kamu perlu masuk lagi untuk membuka ${Profil.namaApp}.',
            textAlign: TextAlign.center, style: Tema.isi(14)),
        actionsAlignment: MainAxisAlignment.center,
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialog).pop(),
            child: Text('Batal',
                style: Tema.isi(14,
                    warna: Warna.teksAbu, tebal: FontWeight.w800)),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.of(dialog).pop();
              Navigator.of(context).pushAndRemoveUntil(
                MaterialPageRoute<void>(builder: (_) => const LoginScreen()),
                (rute) => false,
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Warna.primer,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
            ),
            child: Text('Keluar', style: Tema.judul(14, warna: Colors.white)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: EdgeInsets.zero,
      children: [
        Container(
          decoration: const BoxDecoration(
            color: Warna.primer,
            borderRadius: _lengkung,
          ),
          child: ClipRRect(
            borderRadius: _lengkung,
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
                    padding: const EdgeInsets.fromLTRB(20, 24, 20, 32),
                    child: Column(
                      children: [
                        const FotoProfil(ukuran: 118),
                        const SizedBox(height: 16),
                        Text(Profil.namaLengkap,
                            textAlign: TextAlign.center,
                            style: Tema.judul(24, warna: Colors.white)),
                        const SizedBox(height: 4),
                        Text('NIM ${Profil.nim}',
                            style: Tema.isi(14, warna: Warna.aksen,
                                tebal: FontWeight.w800)),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 22, 20, 24),
          child: Column(
            children: [
              KartuBorneo(
                child: Column(
                  children: [
                    BarisInfo('Nama', Profil.namaLengkap),
                    BarisInfo('NIM', Profil.nim),
                    BarisInfo('Program studi', Profil.prodi),
                    BarisInfo('Kelas', Profil.kelas),
                    BarisInfo('Email', Profil.email),
                  ],
                ),
              ),
              const SizedBox(height: 6),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  onPressed: () => buka(context, const DaftarBacaScreen()),
                  icon: const Icon(Icons.favorite_rounded),
                  label: Text('Daftar Baca Saya',
                      style: Tema.judul(15, warna: Warna.primer)),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: Warna.primer,
                    side: const BorderSide(color: Warna.primer, width: 1.4),
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 10),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: () => buka(context, const BiodataScreen()),
                  icon: const Icon(Icons.badge_rounded),
                  label: Text('Biodata Aplikasi',
                      style: Tema.judul(15, warna: Colors.white)),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Warna.primer,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 15),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 10),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  onPressed: () => _dialogLogout(context),
                  icon: const Icon(Icons.logout_rounded),
                  label: Text('Logout',
                      style: Tema.judul(15, warna: Warna.merah)),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: Warna.merah,
                    side: const BorderSide(color: Warna.merah, width: 1.4),
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
