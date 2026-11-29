import 'package:flutter/material.dart';

import '../data/data_app.dart';
import '../theme/tema.dart';
import '../widgets/komponen.dart';

Color _warnaKategori(String kategori) {
  switch (kategori) {
    case 'Akademik':
      return Warna.primer;
    case 'Beasiswa':
      return Warna.kuningTua;
    case 'Kegiatan':
      return Warna.sekunder;
    default:
      return Warna.teksAbu;
  }
}

class PengumumanScreen extends StatelessWidget {
  const PengumumanScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return HalamanBorneo(
      judul: 'Pengumuman',
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          BannerRingkas(
            judul: '${dataPengumuman.length} pengumuman terbaru',
            sub: 'Kabar resmi dari kampus',
            ikon: Icons.campaign_rounded,
          ),
          for (final p in dataPengumuman)
            KartuBorneo(
              onTap: () => buka(context, DetailPengumumanScreen(pengumuman: p)),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Lencana(p.kategori, warna: _warnaKategori(p.kategori)),
                      const Spacer(),
                      Text(p.tanggal,
                          style: Tema.isi(12.5,
                              warna: Warna.teksAbu, tebal: FontWeight.w700)),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Text(p.judul, style: Tema.judul(15)),
                  const SizedBox(height: 6),
                  Text(p.isi,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: Tema.isi(13, warna: Warna.teksAbu)),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

class DetailPengumumanScreen extends StatelessWidget {
  final Pengumuman pengumuman;
  const DetailPengumumanScreen({super.key, required this.pengumuman});

  @override
  Widget build(BuildContext context) {
    final p = pengumuman;
    return HalamanBorneo(
      judul: 'Detail Pengumuman',
      child: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Row(
            children: [
              Lencana(p.kategori, warna: _warnaKategori(p.kategori)),
              const Spacer(),
              const Icon(Icons.event_rounded, size: 16, color: Warna.teksAbu),
              const SizedBox(width: 4),
              Text(p.tanggal,
                  style: Tema.isi(13,
                      warna: Warna.teksAbu, tebal: FontWeight.w700)),
            ],
          ),
          const SizedBox(height: 14),
          Text(p.judul, style: Tema.judul(22)),
          const SizedBox(height: 6),
          Text('Diterbitkan oleh ${p.penerbit}',
              style: Tema.isi(13.5, warna: Warna.sekunder,
                  tebal: FontWeight.w700)),
          const SizedBox(height: 20),
          KartuBorneo(
            child: Text(p.isi, style: Tema.isi(15)),
          ),
        ],
      ),
    );
  }
}
