import 'package:flutter/material.dart';

import '../data/data_app.dart';
import '../theme/tema.dart';
import '../widgets/komponen.dart';

class AktivitasTab extends StatelessWidget {
  const AktivitasTab({super.key});

  @override
  Widget build(BuildContext context) {
    final isi = <Widget>[];
    String kelompok = '';

    for (var i = 0; i < dataAktivitas.length; i++) {
      final a = dataAktivitas[i];
      final terakhir = i == dataAktivitas.length - 1;

      if (a.kelompok != kelompok) {
        kelompok = a.kelompok;
        isi.add(Padding(
          padding: EdgeInsets.only(top: i == 0 ? 0 : 6, bottom: 10),
          child: Text(kelompok, style: Tema.judul(16, warna: Warna.primer)),
        ));
      }

      isi.add(
        IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SizedBox(
                width: 40,
                child: Column(
                  children: [
                    Container(
                      width: 36,
                      height: 36,
                      decoration: const BoxDecoration(
                        color: Warna.aksen,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(a.ikon, size: 19, color: Warna.primer),
                    ),
                    if (!terakhir)
                      Expanded(
                        child: Container(width: 2, color: Warna.garis),
                      ),
                  ],
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: KartuBorneo(
                  margin: const EdgeInsets.only(bottom: 14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(a.waktu,
                          style: Tema.isi(12,
                              warna: Warna.sekunder, tebal: FontWeight.w800)),
                      const SizedBox(height: 3),
                      Text(a.judul, style: Tema.judul(14.5)),
                      const SizedBox(height: 2),
                      Text(a.detail,
                          style: Tema.isi(13, warna: Warna.teksAbu)),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    }

    return SafeArea(
      bottom: false,
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 20, 20, 24),
        children: [
          Text('Aktivitas', style: Tema.judul(28)),
          const SizedBox(height: 4),
          Text('Jejak kegiatan akademikmu belakangan ini',
              style: Tema.isi(14, warna: Warna.teksAbu)),
          const SizedBox(height: 22),
          ...isi,
        ],
      ),
    );
  }
}
