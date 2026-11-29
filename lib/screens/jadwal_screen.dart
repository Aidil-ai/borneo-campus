import 'package:flutter/material.dart';

import '../data/data_app.dart';
import '../theme/tema.dart';
import '../widgets/komponen.dart';

class JadwalScreen extends StatelessWidget {
  const JadwalScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Tab awal = hari ini (Minggu dianggap Senin).
    final hariIni = DateTime.now().weekday - 1;
    final awal = hariIni >= daftarHari.length ? 0 : hariIni;

    return DefaultTabController(
      length: daftarHari.length,
      initialIndex: awal,
      child: HalamanBorneo(
        judul: 'Jadwal',
        bawah: TabBar(
          isScrollable: true,
          indicatorColor: Warna.aksen,
          indicatorWeight: 3,
          labelColor: Colors.white,
          unselectedLabelColor: Colors.white60,
          labelStyle: Tema.judul(14, warna: Colors.white),
          unselectedLabelStyle: Tema.isi(14, tebal: FontWeight.w700),
          tabs: [for (final h in daftarHari) Tab(text: h)],
        ),
        child: TabBarView(
          children: [for (final h in daftarHari) _DaftarHari(hari: h)],
        ),
      ),
    );
  }
}

class _DaftarHari extends StatelessWidget {
  final String hari;
  const _DaftarHari({required this.hari});

  @override
  Widget build(BuildContext context) {
    final sesi = dataJadwal[hari] ?? const <SesiKuliah>[];
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        BannerRingkas(
          judul: hari,
          sub: sesi.isEmpty ? 'Tidak ada kuliah' : '${sesi.length} sesi kuliah',
          ikon: Icons.calendar_month_rounded,
        ),
        if (sesi.isEmpty)
          Padding(
            padding: const EdgeInsets.all(24),
            child: Text('Hari ini kosong. Manfaatkan untuk belajar mandiri.',
                textAlign: TextAlign.center,
                style: Tema.isi(14, warna: Warna.teksAbu)),
          ),
        for (final s in sesi)
          KartuBorneo(
            child: Row(
              children: [
                SizedBox(
                  width: 62,
                  child: Column(
                    children: [
                      Text(s.jam.split(' - ').first, style: Tema.judul(16)),
                      const SizedBox(height: 2),
                      Text(s.jam.split(' - ').last,
                          style: Tema.isi(12.5, warna: Warna.teksAbu)),
                    ],
                  ),
                ),
                Container(
                  width: 4,
                  height: 56,
                  margin: const EdgeInsets.symmetric(horizontal: 14),
                  decoration: BoxDecoration(
                    color: Warna.aksen,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(s.mk.nama, style: Tema.judul(14.5)),
                      const SizedBox(height: 3),
                      Text(s.mk.dosen,
                          style: Tema.isi(12.5, warna: Warna.teksAbu)),
                      const SizedBox(height: 8),
                      Lencana('Ruang ${s.ruang}'),
                    ],
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }
}
