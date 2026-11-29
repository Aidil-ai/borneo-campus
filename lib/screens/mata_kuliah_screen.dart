import 'package:flutter/material.dart';

import '../data/data_app.dart';
import '../theme/tema.dart';
import '../widgets/komponen.dart';

class MataKuliahScreen extends StatelessWidget {
  const MataKuliahScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return HalamanBorneo(
      judul: 'Mata Kuliah',
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          BannerRingkas(
            judul: '${dataMataKuliah.length} mata kuliah',
            sub: '$totalSks SKS pada ${Profil.semester}',
            ikon: Icons.menu_book_rounded,
          ),
          for (final m in dataMataKuliah)
            KartuBorneo(
              onTap: () => buka(context, DetailMataKuliahScreen(mk: m)),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 10, vertical: 12),
                    decoration: BoxDecoration(
                      color: Warna.hijauMuda,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Text(m.kode.replaceAll('TI ', ''),
                        style: Tema.judul(16, warna: Warna.primer)),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(m.nama, style: Tema.judul(14.5)),
                        const SizedBox(height: 3),
                        Text(m.dosen,
                            style: Tema.isi(12.5, warna: Warna.teksAbu)),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  Lencana('${m.sks} SKS'),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

class DetailMataKuliahScreen extends StatelessWidget {
  final MataKuliah mk;
  const DetailMataKuliahScreen({super.key, required this.mk});

  Widget _angka(String nilai, String label) {
    return Expanded(
      child: Column(
        children: [
          Text(nilai, style: Tema.judul(24, warna: Warna.primer)),
          const SizedBox(height: 2),
          Text(label, style: Tema.isi(12, warna: Warna.teksAbu)),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return HalamanBorneo(
      judul: mk.kode,
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          BannerRingkas(
            judul: mk.nama,
            sub: mk.dosen,
            ikon: Icons.menu_book_rounded,
          ),
          KartuBorneo(
            child: Row(
              children: [
                _angka('${mk.sks}', 'SKS'),
                _angka(mk.huruf, 'Nilai huruf'),
                _angka('${mk.angka}', 'Nilai angka'),
                _angka('${(mk.persenHadir * 100).round()}%', 'Kehadiran'),
              ],
            ),
          ),
          KartuBorneo(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Tentang mata kuliah', style: Tema.judul(15)),
                const SizedBox(height: 8),
                Text(mk.deskripsi, style: Tema.isi(14)),
              ],
            ),
          ),
          KartuBorneo(
            child: Column(
              children: [
                BarisInfo('Kode', mk.kode),
                BarisInfo('Dosen pengampu', mk.dosen),
                BarisInfo('Semester', Profil.semester),
                BarisInfo('Pertemuan', '${mk.totalPertemuan} pertemuan'),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
