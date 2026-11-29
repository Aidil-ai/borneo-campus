import 'package:flutter/material.dart';

import '../theme/tema.dart';
import 'aktivitas_tab.dart';
import 'beranda_tab.dart';
import 'pesan_tab.dart';
import 'profil_tab.dart';

class UtamaScreen extends StatefulWidget {
  const UtamaScreen({super.key});

  @override
  State<UtamaScreen> createState() => _UtamaScreenState();
}

class _UtamaScreenState extends State<UtamaScreen> {
  int _indeks = 0;

  final List<Widget> _halaman = const [
    BerandaTab(),
    AktivitasTab(),
    PesanTab(),
    ProfilTab(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(index: _indeks, children: _halaman),
      bottomNavigationBar: _BarNavigasi(
        indeks: _indeks,
        pilih: (i) => setState(() => _indeks = i),
      ),
    );
  }
}

/// Bar navigasi melayang: tab aktif membesar dan berlabel dengan latar emas.
class _BarNavigasi extends StatelessWidget {
  final int indeks;
  final ValueChanged<int> pilih;
  const _BarNavigasi({required this.indeks, required this.pilih});

  static const _ikon = [
    Icons.home_rounded,
    Icons.timeline_rounded,
    Icons.chat_bubble_rounded,
    Icons.person_rounded,
  ];
  static const _label = ['Beranda', 'Aktivitas', 'Pesan', 'Profil'];

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(18, 6, 18, 12),
        child: Container(
          height: 66,
          padding: const EdgeInsets.symmetric(horizontal: 8),
          decoration: BoxDecoration(
            color: Warna.primer,
            borderRadius: BorderRadius.circular(33),
            boxShadow: [
              BoxShadow(
                color: Warna.primer.withOpacity(0.35),
                blurRadius: 20,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: Row(
            children: [
              for (var i = 0; i < _ikon.length; i++)
                Expanded(
                  flex: i == indeks ? 5 : 3,
                  child: GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onTap: () => pilih(i),
                    child: Center(
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 250),
                        curve: Curves.easeOut,
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 10),
                        decoration: BoxDecoration(
                          color: i == indeks ? Warna.aksen : Colors.transparent,
                          borderRadius: BorderRadius.circular(24),
                        ),
                        child: FittedBox(
                          fit: BoxFit.scaleDown,
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                _ikon[i],
                                size: 24,
                                color: i == indeks
                                    ? Warna.primer
                                    : Colors.white70,
                              ),
                              if (i == indeks) ...[
                                const SizedBox(width: 6),
                                Text(_label[i],
                                    style: Tema.judul(12, warna: Warna.primer)),
                              ],
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
